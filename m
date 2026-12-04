Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392918;
	b=uDDW1DgamobZ4atGdyQgKVo2YJR6F8F0NJZMa3eKXBjkXdJ3B4aesJpCY/uPaszp/YF3
	 mygsajACvPdOKo0nPt8OesLIgADbleMnE44VUAEhYABYQhIBdHTPoqZtHtnnQcbn3p3Lb
	 n8+5tv9mbvS5ViH8zqcOHCeus+dv9iV0eSsKKEdaNIV/br59uXJ8yiwFz+vi5M0i4Y4is
	 eS2d6lsHE/fF41rG4x2bsmiuS+gvn+Hp5LOlQIyykildktxXmYVFyT3yQK1yA7LDWGmBi
	 Vjwt+S/5YJhoO+WkPzggvWMzP69aeV3pQhMkJQ2kNJa2h8D8odh1x90TMZvzqreh31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=5NRx/e/jEI9M91VkK9DHKq6dRG/acnSX9QDFd+dSfoI=;
	b=iwE7Gv64ZVGlZOY7i35TtAgtJTHEFfcl96bCZoJwYfZ/0oKMMR1zyY/UTcnuM7xQ9yCs
	 NiLfLKRxROhZ8kbXRlEmsq4H8ap2nSVvwsa+A6jzQ2Z8rZ/ifnrGn+s96COx5dzijDHU5
	 c5Vw0kpNjyzSLC972TuR+GEgS0sakjSrHoACvVuDH0d99bdSolDQuLtzZDKWpz+WFUXa4
	 MVvRnBdEaTwo1kGUP6RYEVePm0LYPpkpCZLD5oseW/wJqrTB8XP7dXrsS/OTyLTR0W3si
	 ogkDsc2j4TKvDLqVeu+QRvyH0/PYJjBAcHs3IP5htNiFH62IKF7Nq5z+9jAMW7+bDgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gyv6/qcN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96E4606A32C;
	Fri,  4 Dec 2026 14:01:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyv6/qcN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0D61F000C2;
	Fri,  4 Dec 2026 14:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392918;
	bh=5NRx/e/jEI9M91VkK9DHKq6dRG/acnSX9QDFd+dSfoI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=gyv6/qcNWQkh4gGHWL0Tf1n6NtObDubIidvBgfVa6VYD7XvfcJZ/kwb8XoUvpbyHa
	 CjeEc5D8w4o6VXL137FhsCsOY5O/bCgq59slf7kS0Ppxq/j7zlXfrJU2405mY4vwFM
	 xtT1GH61O6tE2pbaBubQ4SOk97sZ4lXWGDCslvyy4AuzwQk9OPUkm2YApCIPi6XdC5
	 XJfW8LPjVBweaw1ToRS1++TEx09OuLS2VCDAaeQcPlB5Kp8WWULij5Ez+tmJkCe73D
	 D7L3zsvdDBq/W3R0tm6zuCwke9aa1+DBVMp6X1BZ3lMQQUhxje7bJfMw0Nh4hyuTlo
	 /1TuptNBAk7iw==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Vitaly Wool <vitaly.wool@konsulko.se>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Gary Guo
 <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Alice
 Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo
 Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>,
 Lorenzo Stoakes
 <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Igor Belousov
 <igor.b@beldev.am>, Vitaly
 Wool <vitaly.wool@konsulko.se>
Subject: Re: [PATCH v3 2/3] block: rust: add `discard_granularity` option to
 `GenDiskBuilder`
In-Reply-To: <20261204114322.243697-1-vitaly.wool@konsulko.se>
References: <FHA1L3XkvQpys1jd3WBYnIx90PNsNAh2SZg5MiiQpj31c5Agu7964PMowq_wrj8ztMcjmpv5E2VYjsx_RK-XVA==@protonmail.internalid>
 <20261204114322.243697-1-vitaly.wool@konsulko.se>
Date: Fri, 04 Dec 2026 15:01:46 +0100
Message-ID: <87qzfx5elx.fsf@t14s.mail-host-address-is-not-set>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Vitaly Wool" <vitaly.wool@konsulko.se> writes:

> From: Igor Belousov <igor.b@beldev.am>
>
> Allow Rust block drivers to set the discard granularity of their disks.
> It defaults to the physical block size, which is too small for drivers
> that can only deallocate larger units: the block layer splits discards
> larger than the maximum discard size at multiples of the granularity,
> so with a granularity smaller than the driver's unit, a split can fall
> in the middle of a unit that neither part then covers in full.

This change is part of the dependencies for `rufs`[1][2], the Rust UFS
driver [3].

There might be other things you need in that tree.

Best regards,
Andreas Hindborg

[1] https://github.com/SamsungDS/rufs/commit/dbdc0839f0e7eb89a6a203703791a6146827fead
[2] https://github.com/SamsungDS/rufs/commits/rfc/rufs-dependencies
[3] https://lore.kernel.org/r/20260912-rufs-private-v1-1-716db733e655@samsung.com

