from robot.api.deco import keyword, library
from robot.libraries.BuiltIn import BuiltIn


@library
class Hello:

    def __init__(self):
        self.selLib = BuiltIn().get_library_instance('seleniumLibrary')
    @keyword
    def greet(self):
        """Prints a greeting message."""
        print("Hello World!")


    @keyword
    def add_items_to_cart_and_checkout(self, ProductsList):
        i = 1
        ProductTitles = self.selLib.get_webelements("css:.card-title")
        for product in ProductTitles:
            if product.text in ProductsList:
                self.selLib.click_element(f"xpath:(//*[@class='card-footer']/button[{i}])")

            i = i + 1



