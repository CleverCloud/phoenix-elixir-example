defmodule PhoenixExampleWeb.PageControllerTest do
  use PhoenixExampleWeb.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Phoenix on Clever Cloud"
  end
end
