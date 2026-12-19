/*
  Name: Fernando Contreras
  Date: December 16, 2026
  Assignment: CSD 430 Module 11 - Coding Standards (Assignment 11.2)
  Purpose: The "before" example: it works, but it breaks common Java coding standards on purpose.
*/
package standards;
public class bad_runtime_formatter{
public static String f(int m){
if(m<=0) return "Unknown";
int h=m/60;int r=m%60;
if(h>0) return h+" h "+r+" min";
else return r+" min";}
}
