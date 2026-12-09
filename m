Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823003;
	b=goNgo54gQZX+7a91/Z+3TAuOFbkLYdcYvknbweN9VmWnH0gbF/m1XZoxGR+xHJvVierG
	 IV8ujJOa0lvk0GFJz0cbF5w2Dnap05JbWZz7pNGODcgRVMtSet0+PJt8BUUixEEfAHv7u
	 ZDK4FgMyJNw2HropZ9URGiveLxPSFUA4eHvFgIe7NYmtbdSuZ4OdqyvOo/sEKkwz90v3G
	 JO7pMVYWIjKNXdy1QYQrKG1M9Pxny2121Rpv5yyn5KuxQ6ixW5X8bAvn+Bvjwov1w7uXF
	 j6M6w8MvQyL2OK5NDjiLy/ostzVY4SNmKslSFirhnNViACfIzztDm7LPIr8xfRnf6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP;
	bh=MSzixra/LDS56c7Dj8ljrLBUkMOy2Jrmn4H+UmJGZYs=;
	b=rDwq1UxAY1lb4DW3hx8IFm/cJnxXQxWNkTm3WNkjJVjtUIbbXtQpeg1Wn1oq9lwodRaO
	 Bc2flMIHd1cYmnBYFE64TXMuCLgos8O/l7H5E02DM6OMnvQGgt0+qm6KihvN24f9z1D+c
	 wqQhpGrm4j7GgHgLSKdsiIlayjE3YuUEC/SYXnTOqSt6ujLF7PucPLIAYYkaL1dGSqlbC
	 I1PicHTAIwJEQtkEHGGSQKlM1P1i6f0MReZpUfp6lINGZZuBRuG1ZV+5YWJLU9/QG/Vtz
	 5tX4jbvqAJz/wHn5q2vnd9GODiFY4N+5wBWKtaWZyo6fhJ/MuiAZBFMPnyOuxI8WL/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=gUo1VID3;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C538606A682
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 13:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C538606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=gUo1VID3
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 8C47B240104
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 14:30:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796823000;
	bh=MSzixra/LDS56c7Dj8ljrLBUkMOy2Jrmn4H+UmJGZYs=;
	h=Message-ID:Subject:From:To:Cc:Date:Autocrypt:Content-Type:
	 MIME-Version:OpenPGP:From;
	b=gUo1VID3casBF2c46jYTA/zG0WFDZJwYfMdNTFOhp0NbsadXN1GTpJPSzl/lW+hvB
	 g9DMInyewBj5nU+G3OPVcoG3pQFTzgj33lU228q9RnZrce40iroAFIFWAnrnAV0upC
	 xHDpib0Cnn09rbkBCaW+lNqOTNWEONwshnDwHDu3aFV+Y9LJXJ7WCS8FRrHpk0RKwl
	 p/ZhhFEHMHORihkDP36fjtMHWqFJ9b8FSWqd1uPpO8gkavoGJ7FgNxFRawxYEj6pJc
	 it0wQnjmSJhHsT7JDDgNrrOXCjFWxLMNiNl+WTVlcaln68UFwAAPwI5YJ5gwq4BcPM
	 qY9R2zN624Kow==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jkxXC1qGrz9rxP;
	Wed,  9 Dec 2026 14:29:47 +0100 (CET)
Message-ID: <f5adae1d6a9bf6339264f95754fe6430b281dbfc.camel@posteo.de>
Subject: Re: [PATCH v22 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
From: Markus Probst <markus.probst@posteo.de>
To: Andreas Hindborg <a.hindborg@kernel.org>, Danilo Krummrich
 <dakr@kernel.org>,  Lorenzo Stoakes	 <ljs@kernel.org>, Vlastimil Babka
 <vbabka@kernel.org>, "Liam R. Howlett"	 <liam@infradead.org>, Uladzislau
 Rezki <urezki@gmail.com>, Miguel Ojeda	 <ojeda@kernel.org>, Boqun Feng
 <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,  =?ISO-8859-1?Q?Bj=F6rn?=
 Roy Baron	 <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>,
 Alice Ryhl	 <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida	 <daniel.almeida@collabora.com>, Tamir Duberstein
 <tamird@kernel.org>,  Alexandre Courbot <acourbot@nvidia.com>, Onur
 =?ISO-8859-1?Q?=D6zkan?= <work@onurozkan.dev>, Lyude Paul	
 <lyude@redhat.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Christian Brauner	 <brauner@kernel.org>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Dave Ertman	 <david.m.ertman@intel.com>, Leon
 Romanovsky <leon@kernel.org>, Paul Moore	 <paul@paul-moore.com>, Serge
 Hallyn <sergeh@kernel.org>, David Airlie	 <airlied@gmail.com>, Simona
 Vetter <simona@ffwll.ch>, Alexander Viro	 <viro@zeniv.linux.org.uk>, Jan
 Kara <jack@suse.cz>, Igor Korotin	 <igor.korotin@linux.dev>, Viresh Kumar
 <vireshk@kernel.org>, Nishanth Menon	 <nm@ti.com>, Stephen Boyd
 <sboyd@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,  Krzysztof
 =?UTF-8?Q?Wilczy=C5=84ski?=	 <kwilczynski@kernel.org>, Pavel Tikhomirov
 <ptikhomirov@virtuozzo.com>,  Michal Wilczynski <m.wilczynski@samsung.com>,
 Ira Weiny <iweiny@kernel.org>, Matthew Brost <matthew.brost@intel.com>, 
 Thomas =?ISO-8859-1?Q?Hellstr=F6m?=	 <thomas.hellstrom@linux.intel.com>,
 Johan Hovold <johan@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 Christian =?ISO-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,  Dave Jiang
 <dave.jiang@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, Saeed Mahameed
 <saeedm@nvidia.com>,  Zhi Wang <zhiw@nvidia.com>, Jonathan Cameron
 <jic23@kernel.org>
Cc: Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 driver-core@lists.linux.dev, 	linux-block@vger.kernel.org,
 linux-security-module@vger.kernel.org, 	dri-devel@lists.freedesktop.org,
 linux-fsdevel@vger.kernel.org, 	linux-pm@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-pwm@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-media@vger.kernel.org, 
	linaro-mm-sig@lists.linaro.org, linux-serial@vger.kernel.org, Oliver
 Mangold	 <oliver.mangold@pm.me>, Viresh Kumar <viresh.kumar@linaro.org>,
 Uwe =?ISO-8859-1?Q?Kleine-K=F6nig?=	 <ukleinek@kernel.org>
Date: Wed, 09 Dec 2026 13:29:57 +0000
In-Reply-To: <87tskm4mjw.fsf@t14s.mail-host-address-is-not-set>
References: <20261116-unique-ref-v22-0-12029383206d@kernel.org>
	 <20261116-unique-ref-v22-4-12029383206d@kernel.org>
	 <e4c77581b1c09f8e0c8be570283f653a2a7e2147.camel@posteo.de>
	 <87tskm4mjw.fsf@t14s.mail-host-address-is-not-set>
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
 keydata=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
 jfGillcaQOqFZ3WwVqyzG1BUfTow==
Content-Type: multipart/signed; micalg="pgp-sha256";
	protocol="application/pgp-signature"; boundary="=-i6Ykhd2acSCzNkhN2qnd"
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt


--=-i6Ykhd2acSCzNkhN2qnd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 2026-12-09 at 14:21 +0100, Andreas Hindborg wrote:
> Markus Probst <markus.probst@posteo.de> writes:
>=20
> > On Mon, 2026-11-16 at 15:21 +0100, Andreas Hindborg wrote:
> > > From: Oliver Mangold <oliver.mangold@pm.me>
> > >=20
> > > There are types where it may both be reference counted in some cases =
and
> > > owned in others. For such types, obtaining an `ARef<T>` from a `&T` m=
ay be
> > > unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.
> > >=20
> > > Therefore, we split `AlwaysRefCounted` into `RefCounted` (which `ARef=
<T>`
> > > would require) and a marker trait to indicate that the `&T` -> `ARef<=
T>`
> > > conversion is sound for the type. A type that implements `Ownable` ma=
y
> > > only implement the marker trait if it allows an `ARef<T>` to exist
> > > together with an `Owned<T>`.
> > >=20
> > > - Rename `AlwaysRefCounted` to `RefCounted`.
> > > - Add a new unsafe trait `AlwaysRefCounted`.
> > > - Implement the new trait `AlwaysRefCounted` for the newly renamed
> > >   `RefCounted` implementations. This leaves functionality of existing
> > >   implementers of `AlwaysRefCounted` intact.
> > >=20
> > > Suggested-by: Alice Ryhl <aliceryhl@google.com>
> > > Signed-off-by: Oliver Mangold <oliver.mangold@pm.me>
> > > [ Andreas: Updated commit message, rebased on v7.4-rc2, converted new
> > >   implementers, relaxed the `ForeignOwnable` bound for `ARef<T>`, upd=
ated
> > >   safety comments. ]
> > > Acked-by: Igor Korotin <igor.korotin.linux@gmail.com>
> > > Acked-by: Danilo Krummrich <dakr@kernel.org>
> > > Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> > > Co-developed-by: Andreas Hindborg <a.hindborg@kernel.org>
> > > Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> > > Acked-by: Uwe Kleine-K=C3=B6nig <ukleinek@kernel.org> # for pwm.rs
> >=20
> > I haven't unterstood yet what use case this has, so I am trusting the
> > other ACKs here. Maybe a precise example would help?
>=20
> There are types that may be both reference counted in some cases and
> owned in others. For such types, obtaining an `ARef<T>` from a `&T` may
> be unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.
>=20
> For instance, in block we want to have both `Owned<Request<_>>` and
> `ARef<Request<_>>`. The `Owned<_>` variant represents unique ownership
> in this case, so it should not co-exist with the `ARef<_>` kind.
>=20
> Before applying this patch, it is always possible to obtain an `ARef<T>`
> when holding `&T`. As `Owned<T>` derefs to `&T`, without this change it
> would be possible to obtain an `ARef<Request<_>>` while holding an
> `Owned<Request<_>>` via the deref on the latter.
>=20
> So we split up the trait to allow types that opt in on the `&Foo` ->
> `ARef<Foo>` conversion, and types that do not. To do this, we rename
> `AlwaysRefCounted` to `RefCounted` and add a new trait
> `AlwaysRefCounted`. We then keep `impl<T: AlwaysRefCounted> From<&T> for
> ARef<T>` for the new trait so that only types that implement both the
> traits get the conversion.
>=20
> Does that make sense?
It does. Thanks!

If I understood it correctly now, `Owned<T>` is an `ARef<T>` with the
invariant that the reference count is 1, which allows it to be safely
mutated.

- Markus Probst

>=20
> Best regards,
> Andreas Hindborg
>=20

--=-i6Ykhd2acSCzNkhN2qnd
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part

-----BEGIN PGP SIGNATURE-----

iQJPBAABCAA5FiEEgnQYxPSsWOdyMMRzNHYf+OetQ9IFAmsZV8obFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEDR2H/jnrUPSxCsP/iLECvUfXH2KJVI+e6AJ
ClmvYhaTyjO6az3cN9gfOQBn6gFFobrrvWLZmXkd89/f69ORRvp1IWE3McKGWrzc
bILclsjLd1uhCM0cG6KbclEY4YKpKrxam0LVbaslQA+N1xBh8zWX9kR7TCLAWzGD
IM0T9lmQu1Ej8/7Dj5pEtPRAi8Nqa3aeBwLYcqc8Fuc8U1YT3UxAW8Y6uRfZvwks
ds05hVoULtzuuIOdRe+QyC5tQqy+kM1goXZr2GEO6PMXFiPuXOetw6pzWKNgdOIr
wuv9DbUusRtOoX6xcEucdatipL3qx9+OIeNTh9NZH8Hi45aQLJSiJZS9P6eqwbSd
GFNXqtc3mGjmw37DmdxO+2Pq8QQhrcqukrLsSgYVaZQvj3yzUqIlzCB93IZNBBNv
0engMFZ2RxjOPntgCkNuU9hhYr/8xzpzjQ/ATrrbSPcC5klNMD0xN+lWxaIN67dR
iLKsxfTcT5Ouq9g7ZjrNzuvdyhKGLt+IDihLjFKKgrjkD39jETCU8ZEY4ijMZ8Ph
X7WEm6ULji1PsNptAPmFnYNFy9UiQe5nIQX4anbNURPX53Ilv/LnCWD3qu+9Pe6b
L+8LgAVO+pu146mANL13g3ZaH++lJ/ZShT5bhV2Mg+jaISoj9+ZvCJtHXVg2LgyG
ONYQGHbdv8Z/RmlzsP9HSrKK
=fDhm
-----END PGP SIGNATURE-----

--=-i6Ykhd2acSCzNkhN2qnd--
