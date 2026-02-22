import xml.dom.minidom
import re

def pretty_print_xml(file_path):
    # Parse the XML file
    dom = xml.dom.minidom.parse(file_path)
    pretty_xml = dom.toprettyxml(indent="    ")
    
    # Remove the extra blank lines that minidom sometimes adds
    clean_xml = re.sub(r'\n\s*\n', '\n', pretty_xml)
    
    # Save it back to the file
    with open(file_path, "w", encoding="utf-8") as f:
        f.write(clean_xml)