Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001097;
	b=1tDF9dN8ki0QZrIDhXFPlWiTfzLqMUgDdrcR1NLtdg9k6jIhJVGJdgClqqFkWIq+p/a6
	 ma6dZVei0pdsLM8plOMsR25hFUyNRTpWBKhvNd2TtJ0WxiAjjZhw/8zhMDmTtLSfBdQo9
	 27hYZLKVl/rl1sOQ9eYts6QSa4DwjETjOKb5ykRrKN1KHyQurt6zyjXYK0tFOCr4yQ6oa
	 Sd2kNuD3ikbZjibVJH0jX/W/0dcov+GYzqZpWF8DInGRK/jAX8UKMtyyHCuUbSfQ8AErt
	 IJVSzrpxnpAaWz8nzS49CG1g2CgEdLU9+s776BF1004i9mJk1D8ZzwmtKh52goR9wcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001097;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=7/iWzIZKsGsvgNqLB2MXOumMSycJ0jmftyqe/cVMfXY=;
	b=qfx/r997nhbuHN7JHTF3kin/g4SfPXej4kn+Kzsav0GDjWZkcC3wcXZMH6GZCCv05e6r
	 IPacWd3qfstOJ4EI9mkNUq6R6DK+P3Y+HjKZ5iG07KZSc8PhPmJJ5Q+i0Lbm8tLFWrTAX
	 0naAlPyZ0qtKbLN7VyOPA72OeDERHbt0NBjHyCBwUweWgNxE48ITKdDbS0lqravKYFH+I
	 uIiewacavIA/QnhNEYf/lY28COSAVmJD0M1SqZlc9KNLE32tVPEzpKwN8gnA418egMNjA
	 PKB7a2b8p1y+/tXnjVrbRq93H+RAIL8V341yCcN4bcftUuRy5YMBZSjVLcxwOBMZH6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ufH4+iJy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0679606A681;
	Fri, 11 Dec 2026 14:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ufH4+iJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E0B81F0156C;
	Fri, 11 Dec 2026 14:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797001096;
	bh=7/iWzIZKsGsvgNqLB2MXOumMSycJ0jmftyqe/cVMfXY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ufH4+iJyITivGwSBJfMTQxjc/Ci03xHYdrRFj5oWL7v4G4sxnV6YVhDVwHbSKzNM1
	 CIIhRh2i4vhsjS2Ke00Vbe+89E3gYC8VJcFfWC1XMB6Tobr7rg26sbCe4oBlm0aI82
	 YWhIneUS87n58J20G6xk1M2qvpcIYlR+EDLRjMD0=
Date: Fri, 11 Dec 2026 15:58:13 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Lyude Paul <lyude@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Dave Ertman <david.m.ertman@intel.com>,
	Leon Romanovsky <leon@kernel.org>, Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <sergeh@kernel.org>, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Igor Korotin <igor.korotin@linux.dev>,
	Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Michal Wilczynski <m.wilczynski@samsung.com>,
	Ira Weiny <iweiny@kernel.org>,
	Matthew Brost <matthew.brost@intel.com>,
	Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	Johan Hovold <johan@kernel.org>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Dave Jiang <dave.jiang@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	Saeed Mahameed <saeedm@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Markus Probst <markus.probst@posteo.de>,
	Philipp Stanner <phasta@kernel.org>, rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	driver-core@lists.linux.dev, linux-block@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-fsdevel@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-pci@vger.kernel.org,
	linux-pwm@vger.kernel.org, linux-usb@vger.kernel.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	linux-serial@vger.kernel.org, Oliver Mangold <oliver.mangold@pm.me>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>
Subject: Re: [PATCH v23 4/5] rust: rename `AlwaysRefCounted` to `RefCounted`
Message-ID: <2026121106-outpour-ominous-af22@gregkh>
References: <20261209-unique-ref-v23-0-e0aaf7edc1b5@kernel.org>
 <20261209-unique-ref-v23-4-e0aaf7edc1b5@kernel.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-unique-ref-v23-4-e0aaf7edc1b5@kernel.org>

On Wed, Dec 09, 2026 at 04:30:00PM +0100, Andreas Hindborg wrote:
> From: Oliver Mangold <oliver.mangold@pm.me>
> 
> There are types whose objects may be reference counted in some cases and
> owned in others. For such types, obtaining an `ARef<T>` from a `&T` may
> be unsound, as it allows creation of an `ARef<T>` from a `&Owned<T>`.
> 
> Therefore, split `AlwaysRefCounted` into `RefCounted` (which `ARef<T>`
> would require) and a marker trait to indicate that the `&T` -> `ARef<T>`
> conversion is sound for the type. A type that implements `Ownable` may
> only implement the marker trait if it allows an `ARef<T>` to exist
> together with an `Owned<T>`.
> 
> - Rename `AlwaysRefCounted` to `RefCounted`.
> - Add a new unsafe trait `AlwaysRefCounted`.
> - Implement the new trait `AlwaysRefCounted` for the newly renamed
>   `RefCounted` implementations. This leaves functionality of existing
>   implementers of `AlwaysRefCounted` intact.
> 
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Oliver Mangold <oliver.mangold@pm.me>
> [ Andreas: Updated commit message, rebased on v7.4-rc2, converted new
>   implementers, relaxed the `ForeignOwnable` bound for `ARef<T>`, updated
>   safety comments. ]
> Acked-by: Igor Korotin <igor.korotin.linux@gmail.com>
> Acked-by: Danilo Krummrich <dakr@kernel.org>
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> Acked-by: Uwe Kleine-König <ukleinek@kernel.org> # for pwm.rs
> Acked-by: Christian Brauner <brauner@kernel.org> # fs, pid_namespace
> Acked-by: Markus Probst <markus.probst@posteo.de> # serdev
> Co-developed-by: Andreas Hindborg <a.hindborg@kernel.org>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>


Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
