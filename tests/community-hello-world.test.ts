
import { describe, expect, it } from "vitest";
import { Cl } from "@stacks/transactions";

const accounts = simnet.getAccounts();
const wallet1 = accounts.get("wallet_1")!;

/*
  The test below is an example. To learn more, read the testing documentation here:
  https://docs.hiro.so/stacks/clarinet-js-sdk
*/

//check that this contract is properly deployed
describe("community-hello-world contract", () => {
  it("ensures the contract is deployed", () => {
    const contractSource = simnet.getContractSource("community-hello-world");
    expect(contractSource).toBeDefined();
  });
  
});

// this test checks if user (wallet_1) calls the update-billboard function, billboard should be updated with a new username
// (updated-user-name)
describe("community-hello-world", () => {
  it("allows user to update billboard", () => {
    const updated-user-name = "Clarion";
    const update-billboard = simnet.callPublicFn("community-hello-world", "update-billboard", [Cl. string-ascii 24 (updated-user-name)], wallet1);

    expect(update-billboard.result).toBeOk(Cl.bool(true));

  })

})

