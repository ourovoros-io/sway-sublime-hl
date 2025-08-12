contract;

storage {
	amount: u64 = 0,
}

abi ThisContract {
	#[storage(read)]
	fn get_amount() -> u64;
}

impl ThisContract for Contract {
	/// Returns a u64 from the storage not a Identity
	#[storage(read)]
	fn get_amount() -> u64 {
		// Return the storage amount
		storage.amount.read()
	}
}
