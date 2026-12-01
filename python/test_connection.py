from sqlalchemy import text
from db_connection import get_engine


def test_connection():

    engine = get_engine()

    try:
        with engine.connect() as connection:

            # Test 1: Database connectivity
            result = connection.execute(
                text("SELECT 1")
            )

            print("Database connection successful!")
            print("Test result:", result.scalar())

            # Test 2: Analytical data access
            result = connection.execute(
                text("""
                    SELECT COUNT(*)
                    FROM expert.mart_opportunity_ranking_base
                """)
            )

            print("Analytical data access successful!")
            print("Total records:", result.scalar())

    finally:
        engine.dispose()


if __name__ == "__main__":
    test_connection()