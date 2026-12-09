Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822504;
	b=12DkVz7tWpdmmC3Z0TyuAVix9ks9+8BDN5OvxK/t54NtX8VbeA3C6SlEUmiO5daPyydd
	 HQheh+r4F91gFwJc8EQe9/HAgyDsedGTHFDBjZDdfhwjGUicIXeqUHqh2fzEXN/PywMNQ
	 Yp20pLWIdX4K/43BfhCDbWLNDwHk2Iqx9w2L6FBTd0/vmE8zUTfgmg609vKEKU97W2NDt
	 fFEY3P64szesle8STfvSN8UP2CDDHCWuMCTxEmmPEBdALBALU8TcnDPHrdA7NuxOPhs11
	 rLq1Gup/w1XjRPefp+m2W35fc2eioxj3PqNyhR7E3Tv5cKqeIK/xb6NYVYku84eLdDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/pb7gCJxFQiCYoB4EF74FZ/aTxbFu3Wluz9Fn2iLTAs=;
	b=HjKv4r1QgaIN9ewTof/ap/U7WUJnCCL3xaaxMeX3skZf0XvAzJDqyN1EKf2UeG2q5G4m
	 uczg4slYvWx+ImM6CDaUDfiRqAyjAvbaSAPz/cCoX6Ywpuhq+yDOjkBX0EuZgRWHvSN8O
	 lQbgECt9gUHNa7jPd4Fdag/ko5zON/1bxJqCrTFSgU1gf5vD2sQjp6arS/2fkEczQFZGg
	 EkrZ1/9g45we7GGs68Pq8yY0DV1EspUcQsOZgiPjZsFkXPRKfNh5JEdqx2lyx7Hl+0+in
	 tVLvBNKm2whtQndGKS+PTkEPoFT88ozf/QYuFYRoHaLGjx27BBylWvO6g2Xm8flwN/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B4X8lJ/t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD51606A31D;
	Wed,  9 Dec 2026 13:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4X8lJ/t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29F11F0092B;
	Wed,  9 Dec 2026 13:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822504;
	bh=/pb7gCJxFQiCYoB4EF74FZ/aTxbFu3Wluz9Fn2iLTAs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B4X8lJ/tjpagycjvn8W7w3QBFxLP5iTbuHD9RdBiHq84JnbbbQ7/VU6nktEro8zuE
	 e/tY0upcgZuyonKimV64fdYgV/+FhKts5bLnVfNZNyXmCGgY+p0khmmbGlgeTA1ZbR
	 1LMXjL2BcBH9WdXyBDcKaOzD3FoDqbHegmATvPhVoWb68enMMU/lcfMJ0MAV4VYebR
	 21KG0IHoAcnsiMXQ5riPcHp2oyha2PiYlIxmnjZa4q9pj3tE0CedkBdoGEDS4vOiFX
	 p+nnsm6vFK5T3JYjEIKi98AYyXMxsh8x9tnNmSSeFHDpBBg1j+OulW5jbtKDvK0873
	 DAjIbLI12+nbg==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Markus Probst <markus.probst@posteo.de>, Danilo Krummrich
 <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka
 <vbabka@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, Uladzislau
 Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng
 <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?=
 Roy Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein
 <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, Onur
 =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>, Lyude Paul <lyude@redhat.com>,
 Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Christian Brauner
 <brauner@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Dave Ertman
 <david.m.ertman@intel.com>, Leon
 Romanovsky <leon@kernel.org>, Paul Moore <paul@paul-moore.com>, Serge
 Hallyn <sergeh@kernel.org>, David Airlie <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan
 Kara <jack@suse.cz>, Igor Korotin <igor.korotin@linux.dev>, Viresh Kumar
 <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, Stephen Boyd
 <sboyd@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, Krzysztof
 =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Pavel Tikhomirov
 <ptikhomirov@virtuozzo.com>, Michal Wilczynski <m.wilczynski@samsung.com>,
 Ira Weiny <iweiny@kernel.org>, Matthew Brost <matthew.brost@intel.com>,
 Thomas =?utf-8?Q?Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, Johan
 Hovold
 <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, Christian
 =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>, Dave Jiang
 <dave.jiang@intel.com>, Jason
 Gunthorpe <jgg@ziepe.ca>, Saeed Mahameed <saeedm@nvidia.com>, Zhi Wang
 <zhiw@nvidia.com>, Jonathan Cameron <jic23@kernel.org>
Cc: Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 driver-core@lists.linux.dev, linux-block@vger.kernel.org,
 linux-security-module@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fsdevel@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, linux-serial@vger.kernel.org, Oliver
 Mangold <oliver.mangold@pm.me>, Viresh Kumar <viresh.kumar@linaro.org>, Uwe
 =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Subject: Re: [PATCH v22 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
In-Reply-To: <e4c77581b1c09f8e0c8be570283f653a2a7e2147.camel@posteo.de>
References: <20261116-unique-ref-v22-0-12029383206d@kernel.org>
 <20261116-unique-ref-v22-4-12029383206d@kernel.org>
 <e4c77581b1c09f8e0c8be570283f653a2a7e2147.camel@posteo.de>
Date: Wed, 09 Dec 2026 14:21:23 +0100
Message-ID: <87tskm4mjw.fsf@t14s.mail-host-address-is-not-set>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Markus Probst <markus.probst@posteo.de> writes:

> On Mon, 2026-11-16 at 15:21 +0100, Andreas Hindborg wrote:
>> From: Oliver Mangold <oliver.mangold@pm.me>
>>=20
>> There are types where it may both be reference counted in some cases and
>> owned in others. For such types, obtaining an `ARef<T>` from a `&T` may =
be
>> unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.
>>=20
>> Therefore, we split `AlwaysRefCounted` into `RefCounted` (which `ARef<T>`
>> would require) and a marker trait to indicate that the `&T` -> `ARef<T>`
>> conversion is sound for the type. A type that implements `Ownable` may
>> only implement the marker trait if it allows an `ARef<T>` to exist
>> together with an `Owned<T>`.
>>=20
>> - Rename `AlwaysRefCounted` to `RefCounted`.
>> - Add a new unsafe trait `AlwaysRefCounted`.
>> - Implement the new trait `AlwaysRefCounted` for the newly renamed
>>   `RefCounted` implementations. This leaves functionality of existing
>>   implementers of `AlwaysRefCounted` intact.
>>=20
>> Suggested-by: Alice Ryhl <aliceryhl@google.com>
>> Signed-off-by: Oliver Mangold <oliver.mangold@pm.me>
>> [ Andreas: Updated commit message, rebased on v7.4-rc2, converted new
>>   implementers, relaxed the `ForeignOwnable` bound for `ARef<T>`, updated
>>   safety comments. ]
>> Acked-by: Igor Korotin <igor.korotin.linux@gmail.com>
>> Acked-by: Danilo Krummrich <dakr@kernel.org>
>> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
>> Co-developed-by: Andreas Hindborg <a.hindborg@kernel.org>
>> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
>> Acked-by: Uwe Kleine-K=C3=B6nig <ukleinek@kernel.org> # for pwm.rs
>
> I haven't unterstood yet what use case this has, so I am trusting the
> other ACKs here. Maybe a precise example would help?

There are types that may be both reference counted in some cases and
owned in others. For such types, obtaining an `ARef<T>` from a `&T` may
be unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.

For instance, in block we want to have both `Owned<Request<_>>` and
`ARef<Request<_>>`. The `Owned<_>` variant represents unique ownership
in this case, so it should not co-exist with the `ARef<_>` kind.

Before applying this patch, it is always possible to obtain an `ARef<T>`
when holding `&T`. As `Owned<T>` derefs to `&T`, without this change it
would be possible to obtain an `ARef<Request<_>>` while holding an
`Owned<Request<_>>` via the deref on the latter.

So we split up the trait to allow types that opt in on the `&Foo` ->
`ARef<Foo>` conversion, and types that do not. To do this, we rename
`AlwaysRefCounted` to `RefCounted` and add a new trait
`AlwaysRefCounted`. We then keep `impl<T: AlwaysRefCounted> From<&T> for
ARef<T>` for the new trait so that only types that implement both the
traits get the conversion.

Does that make sense?

Best regards,
Andreas Hindborg


