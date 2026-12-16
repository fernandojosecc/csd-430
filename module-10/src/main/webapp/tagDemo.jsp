<%--
  Name: Fernando Contreras
  Date: December 15, 2026
  Assignment: CSD 430 Module 10 - Creating Custom Tags
  Purpose: Demo page that uses my two custom tags, fc:box and fc:runtime.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- This line connects the prefix "fc" to the tag library described in fernando.tld --%>
<%@ taglib prefix="fc" uri="urn:csd430:fernando-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Custom Tag Demo</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #eef3f9; margin: 0; padding: 24px; }
        .page { max-width: 720px; margin: 0 auto; background-color: #ffffff; padding: 24px 32px; border-radius: 8px; }
        h1 { color: #1f4e79; }
        .box { margin: 16px 0; padding: 12px 16px; background-color: #f4f8fd; border-left: 4px solid #1f4e79; border-radius: 4px; }
        .box h3 { margin: 0 0 8px 0; color: #1f4e79; }
    </style>
</head>
<body>
    <div class="page">
        <h1>Custom Tag Demo</h1>
        <p>Each box below is made by my <strong>fc:box</strong> tag, and each runtime is made by my <strong>fc:runtime</strong> tag.</p>

        <fc:box title="Interstellar">
            <p>Director: Christopher Nolan</p>
            <p>Runtime: <fc:runtime minutes="169"/></p>
        </fc:box>

        <fc:box title="Coco">
            <p>Director: Lee Unkrich</p>
            <p>Runtime: <fc:runtime minutes="105"/></p>
        </fc:box>

        <fc:box title="A short film & a <b>tricky</b> title">
            <p>The title above is escaped by the tag, so the bold tags show as text.</p>
            <p>Runtime: <fc:runtime minutes="45"/></p>
        </fc:box>

        <fc:box title="Unknown runtime">
            <p>A runtime of 0 shows as: <fc:runtime minutes="0"/></p>
        </fc:box>
    </div>
</body>
</html>
