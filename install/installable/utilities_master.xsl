<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

<!--
     A date and time formatting utility
-->
<xsl:import href="utility.date-time.xsl"/>

<!--
     Calculate with dates
-->
<xsl:import href="utility.date-operations.xsl"/>

<!--
     Provides a pagination template
-->
<xsl:import href="utility.pagination.xsl"/>

<!-- Website -->
<xsl:variable name="root" select="normalize-space(/data/params/root)" />
<xsl:variable name="website-name" select="normalize-space(/data/params/website-name)" />
<xsl:variable name="domain" select="normalize-space(/data/params/http-host)" />
<xsl:variable name="workspace" select="normalize-space(/data/params/workspace)" />
<xsl:variable name="workspace-path" select="normalize-space(/data/params/workspace-path)" />

<!-- Current page -->
<xsl:variable name="root-page" select="normalize-space(/data/params/root-page)" />
<xsl:variable name="current-page" select="normalize-space(/data/params/current-page)" />
<xsl:variable name="current-page-id" select="normalize-space(/data/params/current-page-id)" />
<xsl:variable name="current-path" select="normalize-space(/data/params/current-path)" />
<xsl:variable name="parent-path" select="normalize-space(/data/params/parent-path)" />
<xsl:variable name="page-title" select="normalize-space(/data/params/page-title)" />

<!-- Date and time -->
<xsl:variable name="today" select="normalize-space(/data/params/today)" />
<xsl:variable name="current-time" select="normalize-space(/data/params/current-time)" />
<xsl:variable name="this-year" select="normalize-space(/data/params/this-year)" />
<xsl:variable name="this-month" select="normalize-space(/data/params/this-month)" />
<xsl:variable name="this-day" select="normalize-space(/data/params/this-day)" />
<xsl:variable name="this-week-number" select="normalize-space(/data/params/this-week-number)" />
<xsl:variable name="timezone" select="normalize-space(/data/params/timezone)" />

<!-- Author identification -->
<xsl:variable name="cookie-pass" select="normalize-space(/data/params/cookie-pass)" />

<xsl:output method="xml"
    doctype-public="-//W3C//DTD XHTML 1.0 Strict//EN"
    doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd"
    omit-xml-declaration="yes"
    encoding="UTF-8"
    indent="yes" />

<xsl:template match="/">
<html lang="en" dir="ltr">
    <head>
        <title>
            <xsl:choose>
                <xsl:when test="$current-page = 'home'">
                    <xsl:value-of select="$website-name" />
                </xsl:when>
                <xsl:otherwise>
                    <xsl:value-of select="$page-title" />
                    <xsl:text> | </xsl:text>
                    <xsl:value-of select="$website-name" />
                </xsl:otherwise>
            </xsl:choose>
        </title>
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <meta name="format-detection" content="telephone=no" />
        <meta name="color-scheme" content="dark light" />
        <link rel="stylesheet" href="{$root}/app/css/pico.pink.min.css" />
        <link rel="stylesheet" href="{$root}/app/css/sym8.css" />
        <link href="{$root}/favicon.ico" rel="shortcut icon" type="image/x-icon" />
    </head>
    <body>
        <header class="container">
            <p class="website-name">
                <xsl:choose>
                    <xsl:when test="$current-page = 'home'">
                        <xsl:value-of select="$website-name" />
                    </xsl:when>
                    <xsl:otherwise>
                        <a href="{$root}/">
                            <xsl:value-of select="$website-name" />
                        </a>
                    </xsl:otherwise>
                </xsl:choose>
            </p>
        </header>
        <main class="container">
            <h1>
                <xsl:choose>
                    <xsl:when test="$current-page = 'home'">
                        <xsl:value-of select="$website-name"/>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:value-of select="$page-title" />
                    </xsl:otherwise>
                </xsl:choose>
            </h1>
            <xsl:if test="$current-page = 'home'">
                <p>Your Sym8 installation is ready.</p>
                <xsl:choose>
                    <xsl:when test="$cookie-pass">
                        <section>
                            <h2>Your next steps</h2>
                            <ol>
                                <li>
                                    <p><strong>Create the Pages</strong></p>
                                    <p>Create the <a href="{$root}/symphony/blueprints/pages/" target="_blank" rel="noopener">Pages</a> that your new project needs.</p>
                                    <p class="note">You can find the newly created pages under <code>/workspace/pages</code>. You can assign content to them directly from the XML or control the output using the master template (<code>/workspace/utilities/master.xsl</code>).</p>
                                </li>
                                <li>
                                    <p><strong>Create the Sections</strong></p>
                                    <p>Create the <a href="{$root}/symphony/blueprints/sections/" target="_blank" rel="noopener">Sections</a>, that store the content for your pages in the database.</p>
                                    <p class="note">Most sections should include a checkbox (Online) and a date field. This allows you to quickly set entries to offline (Online = <code>no</code>) and publish content on a schedule.</p>
                                </li>
                                <li>
                                    <p><strong>Create the Data Sources</strong></p>
                                    <p>Create the <a href="{$root}/symphony/blueprints/datasources/" target="_blank" rel="noopener">Data Sources</a>, that output the stored content from the database in the XML.</p>
                                    <p class="note">To write the content from the sections to the XML, you must retrieve it via data sources and attach it to the corresponding pages.</p>
                                    <p class="note">Please note the <a href="https://sym8.io/docs/data-sources/#parameters" target="_blank" rel="noopener">required and forbidden parameters<span aria-hidden="true"> ↗</span></a>: You can use them to powerfully control data sources and influence their execution.</p>
                                </li>
                                <li>
                                    <p><strong>Create Events</strong> if necessary</p>
                                    <p>Create <a href="{$root}/symphony/blueprints/events/" target="_blank" rel="noopener">Events</a> if necessary,  e.g., if a page is to contain a form that users can fill out.</p>
                                    <p class="note">You can find all events under <code>/workspace/events</code>.</p>
                                </li>
                                <li>
                                    <p><strong>Debug your project</strong></p>
                                    <p>Use the <strong>Debug Devkit</strong> to inspect the XML generated by your pages. Simply add <code>?debug</code> to each frontend URL.</p>
                                    <p class="note">This is especially useful when creating and testing data sources and events: you can check whether data sources are executed and which entries they return, and verify that events are executed and store the submitted data in the configured sections.</p>
                                </li>
                            </ol>
                        </section>
                    </xsl:when>
                    <xsl:otherwise>
                        <p>Create your sections, data sources and pages to build your project exactly the way you need it.</p>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:if>
        </main>
        <footer class="container">
            <xsl:if test="$cookie-pass">
                <p>Take me to the <a href="{$root}/symphony/">Symphony backend</a>.</p>
            </xsl:if>
            <p class="footer-license">
                <xsl:text>© </xsl:text>
                <xsl:value-of select="$this-year"/>
                <xsl:text> </xsl:text>
                <xsl:value-of select="$website-name"/>
                <xsl:text> | </xsl:text>
                <xsl:text>Built with </xsl:text>
                <a href="https://sym8.io/?utm_source={$domain}" class="secondary" target="_blank" rel="noopener">
                    <xsl:text>Sym8</xsl:text>
                    <span class="visually-hidden"> (external link)</span>
                    <span aria-hidden="true"> ↗</span>
                </a>
            </p>
        </footer>
    </body>
</html>
</xsl:template>

</xsl:stylesheet>
