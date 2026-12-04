Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391564;
	b=nCv23UBmqddDDaPh2NiojzVdU/lCfvtlZd7BOUvvALgotBGvMVVPGyxFgkHGEOOVF278
	 hKHtPOzqsYZXcOQGragqurjdxA/669rMKLDN4lXqynvcgcOkt5cscDTglvV7Nes0sKD3N
	 im3XQLMQBgTxV0mb2boGm548+Pz5nHE3pBnW5qwME5RG1DWSuVSDmRY/PZFOX5JxY3pVH
	 4vU74+SwwQSwUkLcBammgADBGwJRipPHGU4Iuih+HwZ9K0w3RbGX9kAc53NujkntVy3Zr
	 5r5MwgvMoTlW2Q54+iQmfqBkNLyE+TI+fTAKaoRnS6rniI0TJ2Qeq8r11RvUpnMqKLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Q3ARW25kDe9Vx5UigfscKrFbTzamikPuhpewtgRfzFQ=;
	b=3NgjDS+x+1lDFnzdfK+D0dKo3V4ElPJifT+64F6g5st/w8skT3PHFiO+0kzZiSwJk5Nh
	 u+edUscTgRIVSaN2kXKERoxNRBH4LbVqbk40CyuGE0xgh7qmffSW5vD8BgLmFV2kyrcxl
	 v6sMUhVS5Vt/MfVwUpXOr8IDLRPUA05VqEgrkN85Gt0caT10H3gIqHVHxJyc5dZzkOBhM
	 CCesBO1WRXg+Etqx00SYBBOoLTX8NhWRp3w1k5VI1QHr2edHxVFlfRfPweuURNtTtfCRO
	 xWy5TjSGj4RIKQ9FHbT9lC623xz4j1RdhVk4i9SGVWRPsSU3Xj795LfGjZM/Qa1hemw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFdTGcHf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D3F606A322;
	Fri,  4 Dec 2026 13:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFdTGcHf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFEE31F000C2;
	Fri,  4 Dec 2026 13:39:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391564;
	bh=Q3ARW25kDe9Vx5UigfscKrFbTzamikPuhpewtgRfzFQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bFdTGcHf0uI/vescP9bcyNiFnMTwy7t3/jIW1jBe2Rb4gQlIQqAzfcy9LfbjGb3yI
	 jjJt5fJsCBwp5sJCnjPz3Wj4koQHmo57SrdamL+Oe2SPuypEG4KJmOCOP3+UDnu4yL
	 A1kVWQdsEyQK+mziMfiIqZMUPmQAc7sCNEymvlXk1D2HYvJQ1L5lPs1/b1yiMjJPAB
	 UpV/IRLJzxJAF4gU6Tj3EjFUUx+kl/VU3GiFzdLWrzokTO9HeqlwY3WXESnBHbSiEc
	 bH/Rm0J62oqum1xwHoApea0W3dDWTnQT0cp4Sjh4dFQLY62fQgvOBhvFjwcZgXkmIf
	 HVtjkbVwnrPZw==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Shengqiang Zeng <poilandgginchi@gmail.com>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, Yingjie Wang <x-professor@outlook.com>,
 linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rnull: reject device size overflow
In-Reply-To: <20261204094213.2149164-1-poilandgginchi@gmail.com>
References: <L7GePTQrBqxYMnMfFQVg-AF2X-IgMeP-354uGDGNcy1dmMQKeALW6dqAac8P34TXe2xkjV8kuEqzpeNz8-slJg==@protonmail.internalid>
 <20261204094213.2149164-1-poilandgginchi@gmail.com>
Date: Fri, 04 Dec 2026 14:39:14 +0100
Message-ID: <8733sd6u7x.fsf@t14s.mail-host-address-is-not-set>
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

"Shengqiang Zeng" <poilandgginchi@gmail.com> writes:

> The configfs size attribute accepts any u64 value in MiB.
> NullBlkDevice::new() converts it to a count of 512-byte sectors with
> capacity_mib << (20 - SECTOR_SHIFT). Bits shifted out of the u64 are
> silently discarded, so 2^53 MiB becomes zero sectors and 2^53 + 1 MiB
> becomes 2048 sectors. Smaller values can also exceed
> BLK_DEV_MAX_SECTORS and are clamped by set_capacity().
>
> Reject sizes above BLK_DEV_MAX_SECTORS / SECTORS_PER_MIB in the
> configfs store before updating the saved size. Also use checked_mul()
> and check the resulting sector count in NullBlkDevice::new(),
> returning -EINVAL if either limit is exceeded. Validate capacity before
> allocating the tag set or queue data. This prevents a device from being
> created with a wrapped or clamped capacity.
>
> Apply the same overflow and capacity bounds proposed for C null_blk
> in the linked patch by Yingjie Wang.
>
> Fixes: d969d504bc13 ("rnull: enable configuration via `configfs`")
> Link: https://lore.kernel.org/all/20261201140214.346038-1-x-professor@out=
look.com/
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>

Overall looks good to me.

Please make sure to address the relevant maintainers:

  git format-patch -1 --stdout HEAD | scripts/get_maintainer.pl --norolesta=
ts

  Jens Axboe <axboe@kernel.dk>
  Andreas Hindborg <a.hindborg@kernel.org>
  Boqun Feng <boqun@kernel.org>
  Miguel Ojeda <ojeda@kernel.org>
  Gary Guo <gary@garyguo.net>
  "Bj=C3=B6rn Roy Baron" <bjorn3_gh@protonmail.com>
  Benno Lossin <lossin@kernel.org>
  Alice Ryhl <aliceryhl@google.com>
  Trevor Gross <tmgross@umich.edu>
  Danilo Krummrich <dakr@kernel.org>
  Daniel Almeida <daniel.almeida@collabora.com>
  Tamir Duberstein <tamird@kernel.org>
  Alexandre Courbot <acourbot@nvidia.com>
  "Onur =C3=96zkan" <work@onurozkan.dev>
  Asahi Lina <lina+kernel@asahilina.net>
  Greg Kroah-Hartman <gregkh@linuxfoundation.org>
  Thomas Zimmermann <tzimmermann@suse.de>
  Zhi Wang <zhiw@nvidia.com>
  Joel Fernandes <joelagnelf@nvidia.com>
  Carlos Llamas <cmllamas@google.com>
  linux-block@vger.kernel.org
  linux-kernel@vger.kernel.org
  rust-for-linux@vger.kernel.org

Or just use b4 for sending patches, that is much simpler [1].

> ---
> Changes in v2:
> - Move MAX_SECTORS and SECTORS_PER_MIB to rust/kernel/block.rs (Andreas).
> - Define MAX_SECTORS from the C BLK_DEV_MAX_SECTORS macro. Move the
>   macro to include/linux/blkdev.h and add a bindgen constant helper.
> - Use the shared block-layer constants in rnull.
>
> v1: https://lore.kernel.org/all/20261203115742.384873-1-poilandgginchi@gm=
ail.com/
>
> Applied with git am --whitespace=3Derror on v7.4-rc5 (fe6ff8d5d675).
> Build-tested rust/kernel.o, drivers/block/rnull/rnull.o and block/genhd.o
> on x86_64 with LLVM=3D1, CONFIG_RUST=3Dy and CONFIG_BLK_DEV_RUST_NULL=3Dy.
> The standalone capacity conversion model passes all nine tests.
>
>  block/blk.h                     |  1 -
>  drivers/block/rnull/configfs.rs |  9 +++++++++
>  drivers/block/rnull/rnull.rs    | 14 +++++++++++++-
>  include/linux/blkdev.h          |  2 ++
>  rust/bindings/bindings_helper.h |  1 +
>  rust/kernel/block.rs            |  6 ++++++
>  6 files changed, 31 insertions(+), 2 deletions(-)
>
> diff --git a/block/blk.h b/block/blk.h
> index 105fff157bfb..13fa24aa05ea 100644
> --- a/block/blk.h
> +++ b/block/blk.h
> @@ -23,7 +23,6 @@ struct elv_change_ctx;
>   */
>  #define BLK_DEF_MAX_SECTORS_CAP	(SZ_4M >> SECTOR_SHIFT)
>
> -#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
>  #define	BLK_MIN_SEGMENT_SIZE	4096
>
>  /* Max future timer expiry for timeouts */
> diff --git a/drivers/block/rnull/configfs.rs b/drivers/block/rnull/config=
fs.rs
> index 34ef96fa125f..65bf87f96b1a 100644
> --- a/drivers/block/rnull/configfs.rs
> +++ b/drivers/block/rnull/configfs.rs
> @@ -247,6 +247,15 @@ impl configfs::AttributeOperations<3> for DeviceConf=
ig {
>          let text =3D core::str::from_utf8(page)?.trim();
>          let value =3D text.parse::<u64>().map_err(|_| EINVAL)?;
>
> +        // `NullBlkDevice::new()` converts MiB to 512-byte sectors by
> +        // multiplying by `SECTORS_PER_MIB`. Reject values that would ov=
erflow
> +        // that conversion, or that exceed the maximum block device capa=
city,
> +        // instead of letting the device be created with a silently trun=
cated
> +        // or clamped capacity.
> +        if value > super::MAX_CAPACITY_MIB {
> +            return Err(EINVAL);
> +        }
> +
>          guard.capacity_mib =3D value;
>          Ok(())
>      }
> diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
> index 13048cea8bb0..6d28192ddd3c 100644
> --- a/drivers/block/rnull/rnull.rs
> +++ b/drivers/block/rnull/rnull.rs
> @@ -51,6 +51,9 @@ impl kernel::InPlaceModule for NullBlkModule {
>
>  struct NullBlkDevice;
>
> +/// Maximum capacity in MiB that does not exceed [`block::MAX_SECTORS`].
> +pub(crate) const MAX_CAPACITY_MIB: u64 =3D block::MAX_SECTORS / block::S=
ECTORS_PER_MIB;

Can you move this constant to configfs.rs where it is used and then do
not export it?

Best regards,
Andreas Hindborg

[1] https://b4.docs.kernel.org/en/latest/

