Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588250;
	b=PN31yOQgwU4TEK/2TcksqIUrilijP+xD+z1YMXMng0x9lIxolVeEj6w5JYkoFnnVM9sz
	 skN97g5LBDpI+oNL9ex/dlR2/aVF5WiWVLBLaV2KDEctaRSmHRxLv3W0pxuIpu/C+IN0s
	 CoNPgVHt9UwmpvVKF4VaIb96WmjQoKQZedIL216QihbrF3s5i8lW8561neFwbHazcH7bq
	 htLnatyRerq4NWcUec+YjaI9JE8MUyRd34njx4KkPeHMam7ujUhubpvXTkzr4wNkcnE5s
	 lfewHmC3icI09RbSdCchpEJ/15XouVSIOG0jY3FvoBZKvLcTdJO6xVyLAMaymp5rf+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588250;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DWRhnLIjKUie/7mqGh3H8kgiYMZBGu1BkC1KvuzBGps=;
	b=iNvy1oqpDfNUTcwTsbpLQ836Aeo7V2UXp1FPVhfkKt4P7U7TkOYibdL9vA8LiGNy81qy
	 Ebzl9LLyBCc9wisdkvHYIggp5Y4YceitFRPFPXE7QQOKPxDUXle4tEvXWQZmBDhnzICUN
	 lJTr+X7qRdoVVxzkSCOgqyybm7bm06Rx2ALtbHhyUlX2zEEQOiUKpwbMTJ6/Ei0+EafrM
	 coAfzZfAA5yo//5oWFrtZkRGHLaFAzBY7fPnTj67vICkZQSz7wmsPhWdRoIm33ZqcdvLL
	 gDaOfC05gGr8tiLDDjYRDmV7c2SfTPLfF6up39z21Ndhl+5bhV+PneU3eI82GgPwrXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVIHmLQJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECE1606A32D;
	Fri, 18 Dec 2026 10:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UVIHmLQJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ECEA1F000D9;
	Fri, 18 Dec 2026 10:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588249;
	bh=DWRhnLIjKUie/7mqGh3H8kgiYMZBGu1BkC1KvuzBGps=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=UVIHmLQJcBhAKrcjDt6+kDtzUf/DHfLNaxZQ2oghvZucEBU7ZDVSOmsrm/EapKBe6
	 drBTTxnltu3Vua3/pP58A7E/KxUlS1saD/tGi8crxcI9CkbklJIDvNJCKqBV9o4Gc0
	 a9wETBg9gWaAd5xP9zkmdLgYZGOHvzfYuwLfO6D/sW7aMn7WrlyfPJPVfJXAtb2XHn
	 Yipo+74TgMb1ygFlCQNEL12yfoV8mFZq11N0//8CqigzXURR+z/JE84lgcu1RLMR2u
	 ya6wXJeundLkyZb99TdBH7SfHJQ/XKj7ViOy9O8s/Cv0ARdC1rewyDH82IKOVD8nsO
	 e7fTJKCxw0HmQ==
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3] rnull: reject device size overflow
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
 Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Asahi Lina <lina+kernel@asahilina.net>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, Zhi Wang <zhiw@nvidia.com>, 
 Joel Fernandes <joelagnelf@nvidia.com>, Carlos Llamas <cmllamas@google.com>, 
 Yingjie Wang <x-professor@outlook.com>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
In-Reply-To: <20261204145156.2564382-1-poilandgginchi@gmail.com>
References: <20261204145156.2564382-1-poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 11:03:36 +0100
Message-Id: <179758821666.3884985.13618926476705991402.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=9042; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=KT+s6RNeDuSkcONJeOixi9NmD3442R9UdPceHkrZh1A=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrJQT6SMXfIBqkGpKMbr/qE7jFUz7zIlxRW7+Rt
 34aVBtHy7iJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayUE+gAKCRD6UCkIqsW9
 0HW5EACZXeEgg7TqDp93594+5CwAM/7s/KHaZTvgh2gG5N2y2g+QSMSYHM/gnRs2YaiXDRDju1Y
 dmKUwVZ1BFGU/p0NMrF6/HgpQxPNVRO0oND3ZuXYhBNrmF9xYkUC6Z5rS4cGkAQzog3Q311txo6
 oJwys+7oHCj4Yffh1k81cokq1KTQQ5v7DBVNUM8o8CeJE5aqBp+XB07qZRTcz3miekVVztzqJpP
 z4bMbaiLJLqUV2aJQ3FjdrNHnF0kYHvqHcnXj/sqC4wa0tXR4w1J8mdnsm9PdYs2HfE2oOs4JCL
 xHHLjvqIVOrjwEsMfs8okXEa9MFHnLgg+vaFl240vYkgtN08wYpP35eJvHVKjl5WycJ/QbWU/dQ
 0lbYjDPmeYQak7mw+qv08HTP1rT0k/5uq4kxTDRO7ks0W6zQXRte5hQ1pGjX6HzdXkrR8+gQQvI
 gjg0nY/X3PvqfJa6GIp0+ckSqTHB0vVBDBTIGpehz7d8VpklSqLa6ZmtJb0WhlpvAz7GA4ybmkG
 vPQzud6SI05WhhwnAq3D46SPGJ+4GQQpHLejTNddClEn6jOExNsTxVB5cB4jQJBaTaF4E14w6AL
 pChseJ193CXRGKFA9yy/DP71QR0L3TdxBZAFzb/hI2OqE8QEXa6Wd5M15PNsdwuYGhUYvtOrJzD
 ZIx5Zq0cOWBe5Qw==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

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
> Link: https://lore.kernel.org/all/20261201140214.346038-1-x-professor@outlook.com/
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---
> Changes in v3:
> - Move MAX_CAPACITY_MIB to configfs.rs and make it private (Andreas).
> - Include the maintainers listed in the v2 review in the recipients.
> 
> v2: https://lore.kernel.org/all/20261204094213.2149164-1-poilandgginchi@gmail.com/
> 
> Changes in v2:
> - Move MAX_SECTORS and SECTORS_PER_MIB to rust/kernel/block.rs (Andreas).
> - Define MAX_SECTORS from the C BLK_DEV_MAX_SECTORS macro. Move the
>   macro to include/linux/blkdev.h and add a bindgen constant helper.
> - Use the shared block-layer constants in rnull.
> 
> v1: https://lore.kernel.org/all/20261203115742.384873-1-poilandgginchi@gmail.com/
> 
> Applied with git am --whitespace=error on v7.4-rc5 (fe6ff8d5d675).
> Build-tested rust/kernel.o, drivers/block/rnull/rnull.o and block/genhd.o
> on x86_64 with LLVM=1, CONFIG_RUST=y and CONFIG_BLK_DEV_RUST_NULL=y.
> The standalone capacity conversion model passes all nine tests.
> 
>  block/blk.h                     |  1 -
>  drivers/block/rnull/configfs.rs | 21 ++++++++++++++++++---
>  drivers/block/rnull/rnull.rs    | 11 ++++++++++-
>  include/linux/blkdev.h          |  2 ++
>  rust/bindings/bindings_helper.h |  1 +
>  rust/kernel/block.rs            |  6 ++++++
>  6 files changed, 37 insertions(+), 5 deletions(-)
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

This moves a block core macro from the private block/blk.h to the public
include/linux/blkdev.h and thus changes the public API. This has to be clearly
mentioned in the commit message. You may even want to split it out to a separate
patch: "block: move BLK_DEV_MAX_SECTORS to blkdev.h", with a short commit
message on why the macro has to be public (the Rust abstraction needs it).

>  #define	BLK_MIN_SEGMENT_SIZE	4096
>  
>  /* Max future timer expiry for timeouts */
> diff --git a/drivers/block/rnull/configfs.rs b/drivers/block/rnull/configfs.rs
> index 34ef96fa125f..a6f5268314c0 100644
> --- a/drivers/block/rnull/configfs.rs
> +++ b/drivers/block/rnull/configfs.rs
> @@ -2,9 +2,12 @@
>  
>  use super::NullBlkDevice;
>  use kernel::{
> -    block::mq::gen_disk::{
> -        GenDisk,
> -        GenDiskBuilder, //
> +    block::{
> +        self,
> +        mq::gen_disk::{
> +            GenDisk,
> +            GenDiskBuilder, //
> +        }, //
>      },
>      configfs::{
>          self,
> @@ -25,6 +28,9 @@
>      sync::Mutex, //
>  };
>  
> +/// Maximum capacity in MiB that does not exceed [`block::MAX_SECTORS`].
> +const MAX_CAPACITY_MIB: u64 = block::MAX_SECTORS / block::SECTORS_PER_MIB;
> +
>  pub(crate) fn subsystem() -> impl PinInit<kernel::configfs::Subsystem<Config>, Error> {
>      let item_type = configfs_attrs! {
>          container: configfs::Subsystem<Config>,
> @@ -247,6 +253,15 @@ fn store(this: &DeviceConfig, page: &[u8]) -> Result {
>          let text = core::str::from_utf8(page)?.trim();
>          let value = text.parse::<u64>().map_err(|_| EINVAL)?;
>  
> +        // `NullBlkDevice::new()` converts MiB to 512-byte sectors by
> +        // multiplying by `SECTORS_PER_MIB`. Reject values that would overflow
> +        // that conversion, or that exceed the maximum block device capacity,
> +        // instead of letting the device be created with a silently truncated
> +        // or clamped capacity.
> +        if value > MAX_CAPACITY_MIB {
> +            return Err(EINVAL);
> +        }
> +
>          guard.capacity_mib = value;
>          Ok(())
>      }
> diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
> index 13048cea8bb0..269f55d65168 100644
> --- a/drivers/block/rnull/rnull.rs
> +++ b/drivers/block/rnull/rnull.rs
> @@ -59,12 +59,21 @@ fn new(
>          capacity_mib: u64,
>          irq_mode: IRQMode,
>      ) -> Result<GenDisk<Self>> {
> +        // Reject capacities that cannot be represented as a 512-byte sector
> +        // count instead of silently truncating the shifted-out bits, and
> +        // reject capacities that the block layer would have to clamp to
> +        // `BLK_DEV_MAX_SECTORS`.
> +        let capacity_sectors = capacity_mib
> +            .checked_mul(block::SECTORS_PER_MIB)
> +            .filter(|sectors| *sectors <= block::MAX_SECTORS)

With the check in the configfs store, `capacity_mib` can never exceed
MAX_CAPACITY_MIB here, so this path is unreachable from the only caller. Keeping
it as a second line of defence is fine, but the comment above reads as if this
is the primary check. Consider saying that the store already rejects these
values and that this guards against future callers.

> +            .ok_or(EINVAL)?;
> +
>          let tagset = Arc::pin_init(TagSet::new(1, 256, 1), GFP_KERNEL)?;
>  
>          let queue_data = Box::new(QueueData { irq_mode }, GFP_KERNEL)?;
>  
>          gen_disk::GenDiskBuilder::new()
> -            .capacity_sectors(capacity_mib << (20 - block::SECTOR_SHIFT))
> +            .capacity_sectors(capacity_sectors)
>              .logical_block_size(block_size)?
>              .physical_block_size(block_size)?
>              .rotational(rotational)
> diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
> index 215753171cef..3acdcb895394 100644
> --- a/include/linux/blkdev.h
> +++ b/include/linux/blkdev.h
> @@ -58,6 +58,8 @@ extern const struct class block_class;
>  #define DISK_MAX_PARTS			256
>  #define DISK_NAME_LEN			32
>  
> +#define	BLK_DEV_MAX_SECTORS	(LLONG_MAX >> 9)
> +
>  #define PARTITION_META_INFO_VOLNAMELTH	64
>  /*
>   * Enough for the string representation of any kind of UUID plus NULL.
> diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
> index 3791af0aadc7..d9ff2be53e17 100644
> --- a/rust/bindings/bindings_helper.h
> +++ b/rust/bindings/bindings_helper.h
> @@ -123,6 +123,7 @@ const gfp_t RUST_CONST_HELPER_GFP_NOWAIT = GFP_NOWAIT;
>  const gfp_t RUST_CONST_HELPER___GFP_ZERO = __GFP_ZERO;
>  const gfp_t RUST_CONST_HELPER___GFP_HIGHMEM = ___GFP_HIGHMEM;
>  const gfp_t RUST_CONST_HELPER___GFP_NOWARN = ___GFP_NOWARN;
> +const u64 RUST_CONST_HELPER_BLK_DEV_MAX_SECTORS = BLK_DEV_MAX_SECTORS;
>  const blk_features_t RUST_CONST_HELPER_BLK_FEAT_ROTATIONAL = BLK_FEAT_ROTATIONAL;
>  const fop_flags_t RUST_CONST_HELPER_FOP_UNSIGNED_OFFSET = FOP_UNSIGNED_OFFSET;
>  
> diff --git a/rust/kernel/block.rs b/rust/kernel/block.rs
> index 32c8d865afb6..99548379c73d 100644
> --- a/rust/kernel/block.rs
> +++ b/rust/kernel/block.rs
> @@ -4,6 +4,9 @@
>  
>  pub mod mq;
>  
> +/// Maximum sector count accepted by the block layer.
> +pub const MAX_SECTORS: u64 = bindings::BLK_DEV_MAX_SECTORS;

In the block layer "max sectors" usually means the per request limit
(`queue_limits::max_sectors`, `max_hw_sectors`). `block::MAX_SECTORS` will be
read as that. Since this is the largest device capacity, something like
`DEV_MAX_SECTORS` (mirroring the C name) would avoid the confusion. The doc
comment could also be more precise, for example "Maximum capacity of a block
device, in sectors. `set_capacity()` clamps larger values to this."

> +
>  /// Bit mask for masking out [`SECTOR_SIZE`].
>  pub const SECTOR_MASK: u32 = bindings::SECTOR_MASK;
>  
> @@ -13,6 +16,9 @@
>  /// Size of a sector.
>  pub const SECTOR_SIZE: u32 = bindings::SECTOR_SIZE;
>  
> +/// Number of 512-byte sectors in one MiB.

Nit: the value is derived from SECTOR_SHIFT, so the doc can refer to
[`SECTOR_SIZE`] rather than hard coding 512, e.g. "Number of sectors of
size [`SECTOR_SIZE`] in one MiB."

Best regards,
Andreas

-- 
Andreas Hindborg <a.hindborg@kernel.org>

