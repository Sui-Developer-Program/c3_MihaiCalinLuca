module guestbook_contract::guestbook;

const MAX_LENGTH: u64 = 300;

public struct Message has copy, drop, store {
    content: vector<u8>,
    author: address,
}

public struct GuestBook has key {
    id: UID,
    messages: vector<Message>,
    number_of_messages: u64,
}

fun init(ctx: &mut TxContext) {
    let guestbook = GuestBook {
        id: object::new(ctx),
        messages: vector::empty<Message>(),
        number_of_messages: 0,
    };

    sui::transfer::share_object(guestbook);
}

public fun create_message(content: vector<u8>, ctx: &mut TxContext): Message {
    assert!(content.length() <= MAX_LENGTH, 1);

    let author = ctx.sender();
    Message { content, author }
}

public fun post_message(message: Message, guestbook: &mut GuestBook) {
    vector::push_back(&mut guestbook.messages, message);
    guestbook.number_of_messages = guestbook.number_of_messages + 1;
}
