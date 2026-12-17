Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502756;
	b=Yg1acCWDOkmRfsnO8IqiT1M868XAfTSHAviE3t/BwPAuCRuiZoFs2qzMSj74JU+T3/eD
	 egr7/OILNg5cYTYktp3/1XoDFIdx+n0FvPpJLdFhX2QhxIxmp0GUHI/7hGqaOCcO2x3ik
	 tUjifHfGB7w0fFjka9fs1dUUq+v22IlgJLFCn8PMmdXYU7arzfb70yuTMYBhENOdpL4uQ
	 esOlwxJDCW49ifO1PT0LLoXVE9A7nNQJIgBNAAuM5zWwjQubfMBoxyLyL02Ye3K5lQx+I
	 O4xV5NPfgfrOeVTbJPoqkJxeL2NNo8d0JoUDLJRy1090+0FK4Z3BDrrhSjV5eGHONWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502756;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DSl/zUoC+alApBfXZ/H7+GjYSa0moK+CkLs11spdkzQ=;
	b=SyNaOFys9Cvvk06mEoCbfzWjBIoBvH+UWsQGPzEcJTKNQzPdnPnKnXXHYa7pnjvddNWt
	 Qd5nVuesFYqWBD9QpsWdQqsqBzAmeIet4F5fBuClAgdAosNuuM0LfaF0G1DD4HKginiVK
	 FjFgcVC+3Lhf/qnFg6Qo07+XqbX08i3D33VmbEg/lEomEY7hTvMXihXOdLQF6t4AfpOTf
	 D7idbDFowGmzJjNTa5EVzPl8isUnz8wqeiDWvPQgRe/eKnP7wFa1/8+A+c9lL7CM5jQZX
	 /T1V+fJr3RB4++tV24ntKwrFlI/QDlnofnIDr8d+b3TobBU+1Up9pxOWbm/0oGnS13A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGZi+jT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0031606A31D;
	Thu, 17 Dec 2026 10:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGZi+jT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4EF61F00936;
	Thu, 17 Dec 2026 10:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502756;
	bh=DSl/zUoC+alApBfXZ/H7+GjYSa0moK+CkLs11spdkzQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=jGZi+jT4lB1FF6pGQ97Yz3iU57MDbm1m3VjapOMNqEtyixZLllME0Fqe+W2WKL9Ox
	 Llw3uYUOExgtEaDEWWbLLLP4vKdRPkLsL3f57y8fnFtoks9cG/lDy/TLaBHssqKtST
	 20XoESI81jZViQVCyJDiKfNWvQYx6BbUNNQEoDNWD7Iider0IZHuXDiuIMbrO28LuR
	 wgGEUXGywwGbxYrjMADK9VvCVCOg1Np84Ox9JwwJgpk0l2Bo88LD2u6LazvXVS6Wss
	 EAw2QfvBGN0F8T4RnAxL2zHaBpN7sEHpYVsy0saOp2sKTaBVd9WVFiYNB2aE0XMTj4
	 J1CcP52MQjgFw==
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
Subject: Re: [PATCH v2] rust: block: allow configuring DMA alignment in
 GenDiskBuilder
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
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Vitaly Wool <vitaly.wool@konsulko.se>, linux-block@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, llvm@lists.linux.dev
In-Reply-To: <20261217-batch4-work-v2-1-be7e35af9fe2@gmail.com>
References: <20261217-batch4-work-v2-1-be7e35af9fe2@gmail.com>
Date: Thu, 17 Dec 2026 11:18:26 +0100
Message-Id: <179750270610.3443699.15453206292673068815.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4811; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=zqlUvpuAIZ8WnLmtwox7xsMtdNzrTgHJD1gojFZV7a8=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrI7b1Am835KYFNhQc4dKgas7FfHkHOHgCZ4VPW
 PEnKbv2i8mJAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayO29QAKCRD6UCkIqsW9
 0M7eEACdnrs5PwNYTulPsFI53fQbm8OsOFxFhJLap4tcFNienkhifq4PShWREjUIEhAu28oysYX
 tan8xNvNhYwZHQAd9mTe8qTBxexvHCP0jxVO/XcECZBZ5HlY9chqKNWILeQnQGpPGv6/+QcQU1O
 MkJD/UICClXL00I8GjnvupDA9AGsJYu1FEQE256paQlXRV8xnPXlHDvb4UBmRZVhHiLCuApOe2b
 E+nNV9w0EZgQbGHs5IHyEXFpM7cLJGDm/4DM0g7eeuA9AJJdnp2qKMDRr0BdM9eULQ8NtzH8rh0
 YLRPPivdboo6NKSMqamEHFavmxVEocKdlkFtEGhXjIJDVBqdISMPkPex+w01IP59uaS01U6bfnG
 VRJczPTBau95BCYbHptlI+I2IPLUEJDj/3L9gHCWmYoCS8afmmI0ljXUYWVLtwqY5GRVivotALX
 6G/4j/cT3MSQnOjcIExZaks3ZfkbCsgkrtUcvp59pNFZcgp32CF/5UwwWsByd8K/pDBMDr7bwZP
 bU36upkh7nD8+C+8uMdIRKn/2a+Wr0r810Dmcln/IhB6dIlOP2Px+GGAvoO3LIcdvBFFOzpdTyS
 CP4A6k9Qp5J2H21WE1zUG8vI/k4e0yEAwzaOnCrHMwggPgIrQIvgw1cDYOdnntt+7smkSzSmJVj
 8HnFvZ0BlE5XeVQ==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

> GenDiskBuilder leaves dma_alignment at zero, which the block layer
> replaces with SECTOR_SIZE - 1. Rust null block devices consequently impose
> sector alignment on direct-I/O buffers even though they do not perform
> DMA. The C null_blk driver uses a mask of one, permitting two-byte-aligned
> buffers.
> 
> Add a DMA alignment mask setter and use the same value for rnull. Preserve
> the existing default for other users. Validate that the mask describes a
> power-of-two alignment smaller than or equal to PAGE_SIZE before passing
> it to the block layer, avoiding invalid queue limits and the block-layer
> warning for excessive alignment.
> 
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>

Thanks for adding this. I have it queued in my downstream tree, but I guess
fixing it now is fine.

Please rate limit your re-submissions. Two versions in a few hours create
unnecessary noise on the list. Please allow people to have a look before you
resubmit.

> ---
> Build-tested on x86_64 with LLVM=1 and CLIPPY=1 for rust/kernel.o
> and drivers/block/rnull/rnull.o. The source-derived setter test passed
> 8,193 valid and invalid mask inputs. The exported patch email passes
> git am --whitespace=error on a clean v7.4-rc5 base.
> 
> Changes in v2:
> - Mark the DMA alignment setter inline for cross-crate driver callers.
> 
> v1: https://lore.kernel.org/all/20261217-batch4-work-v1-1-9a7bcd818619@gmail.com/
> ---
>  drivers/block/rnull/rnull.rs     |  2 ++
>  rust/kernel/block/mq/gen_disk.rs | 24 ++++++++++++++++++++++++
>  2 files changed, 26 insertions(+)
>
> diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
> index 13048cea8bb0..fca642238468 100644
> --- a/drivers/block/rnull/rnull.rs
> +++ b/drivers/block/rnull/rnull.rs
> @@ -68,6 +68,8 @@ fn new(
>              .logical_block_size(block_size)?
>              .physical_block_size(block_size)?
>              .rotational(rotational)
> +            // Match the C null_blk driver's two-byte alignment requirement.

Remove the comment please.

> +            .dma_alignment(1)?
>              .build(fmt!("{}", name.to_str()?), tagset, queue_data)
>      }
>  }
> diff --git a/rust/kernel/block/mq/gen_disk.rs b/rust/kernel/block/mq/gen_disk.rs
> index 0fe640f3aec6..40f658f8bc67 100644
> --- a/rust/kernel/block/mq/gen_disk.rs
> +++ b/rust/kernel/block/mq/gen_disk.rs
> @@ -37,6 +37,7 @@ pub struct GenDiskBuilder {
>      logical_block_size: u32,
>      physical_block_size: u32,
>      capacity_sectors: u64,
> +    dma_alignment: u32,
>  }
>  
>  impl Default for GenDiskBuilder {
> @@ -46,6 +47,7 @@ fn default() -> Self {
>              logical_block_size: bindings::PAGE_SIZE as u32,
>              physical_block_size: bindings::PAGE_SIZE as u32,
>              capacity_sectors: 0,
> +            dma_alignment: 0,
>          }
>      }
>  }
> @@ -106,6 +108,27 @@ pub fn capacity_sectors(mut self, capacity: u64) -> Self {
>          self
>      }
>  
> +    /// Set the DMA alignment mask for the device to be built.
> +    ///
> +    /// The mask contains the address bits that must be zero for a user buffer
> +    /// to be accepted by the block layer. For example, `SECTOR_SIZE - 1`
> +    /// requires sector-aligned buffers, while `1` only requires two-byte
> +    /// alignment. A value of zero leaves the block layer default of
> +    /// `SECTOR_SIZE - 1`.
> +    ///
> +    /// The mask must be one less than a power of two and smaller than `PAGE_SIZE`.
> +    /// An invalid mask returns `EINVAL`.

The mask applies to the memory of every bio_vec the driver receives, not only to
user buffers of direct IO. So remove the "user" and just call it buffer.

Please also carry over the contract from the comment on
`queue_limits.dma_alignment` in include/linux/blkdev.h: drivers that
set a mask below 511 must be prepared to handle individual bvecs that
are not a multiple of SECTOR_SIZE. That is the main thing a caller of
this setter needs to know, and it matters for any future safe segment
or bvec abstraction that might otherwise assume sector sized segments.

Make `SECTOR_SIZE` can be an intra-doc link to
[`SECTOR_SIZE`](crate::block::SECTOR_SIZE), and `PAGE_SIZE` to
`kernel::page::PAGE_SIZE`.

Also mention that the block layer can raise the mask (for example for integrity
intervals in blk_validate_integrity_limits()), so the value is a minimum.

> +    #[inline]
> +    pub fn dma_alignment(mut self, dma_alignment: u32) -> Result<Self> {
> +        if dma_alignment >= bindings::PAGE_SIZE as u32
> +            || !dma_alignment.wrapping_add(1).is_power_of_two()

Use `kernel::page::PAGE_SIZE`.

Best regards,
Andreas

-- 
Andreas Hindborg <a.hindborg@kernel.org>

