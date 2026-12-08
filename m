Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708843;
	b=MzqwJ9yZaYvhc0zef/nl+FHyMN3kIaAILuLBQ/drYyMRtEo2bspon6G8PTuPIj3ppBOa
	 RvYc8w9wsOCe5nsSLXHOdYxanmvyK+mNcG8LQWIzlPKXCrT5zU0dUK5hNCJbrKLfxrXnx
	 6oPY6g5hQjkxOe/o2A+enh5jJvkKe/GjVVe+qgFfFDZgSXSuC46yV1XZGY2sLYHZDVvFT
	 rrPYtwaEQwkR3cWTBfxOkKYXCfcxKuAB3k7MS+cCL0nG7SO0ZyJwg3Ej8QrLz5m6gukol
	 H6PazJocHQ6xrp1kVC5V0+vMuusFryP9S64rsvXSvlrtU5v+B2nLUN5ZUxQYPFJnNng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708843;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Subject:
	 X-Lms-Return-Path:Content-Type:Message-Id:X-Original-From:To:Cc:From:
	 Date:Mime-Version:References:Received:Content-Disposition:
	 In-Reply-To;
	bh=LRNwrkwENv6O2f3RfLy98KvsmG2sQ9yoak0PXJmCwmg=;
	b=5iu1OFYuEEMtPnegt7x2HFKt/iTCntMAsoI8yPMeD1T1FF4E7FDiX+f8AjNY2+VK1mvt
	 JOVu692L7eIqht901Ue3F680vzDCm5w/KEYNjXMxLaEFl1yCAgJSOG5uVFZNPGgWsu0LH
	 IszkbNzuSrP1rQMwJMQUztFVDh16+tETiCe652EecaDwSVdoPhERyQQgoX623dLX38H17
	 Bk0krZlriotoPv3Q9Vxb1thGsF05GGBkcV5pojVjFNMH9ywmC5+M4AGfMKVhqWTsBIWpT
	 3/0j5C3NglRMfbc2qTS1W8wEFMMtMs33YqYkJsRmuxFSi+NXSCUEZ1T2J21oOOcsAJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=oq3UvxDJ;
	arc=none smtp.remote-ip=209.127.231.57
Received: from va-2-57.ptr.blmpb.com (va-2-57.ptr.blmpb.com [209.127.231.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDFD606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 05:47:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEDFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=oq3UvxDJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1796708838;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=LRNwrkwENv6O2f3RfLy98KvsmG2sQ9yoak0PXJmCwmg=;
 b=oq3UvxDJO/oqs6IxBOD2TQKv0eJmgQqAnxEfOUdCu/QQi7OIBINVBi1NboPgvLUc/tuDeD
 HLgNe9xK1AYz2ImU6f6hDv2mx9jPh7FI2ZCHjVVg6mWCm2BMJpz9LM4X7C7PnD7TsgteON
 mJoUzp33VVIfG/vzJUWNLzPWkuuml5UrLY5bwGme+6RTphp1ZW7fn5igQOcepvYwtnZI54
 qBj3IScJeh50OvluSqkzY0PQkGHczyIvGdCc4kv5x7DQknks02ZGPCLJscYoJGhgcsCVC3
 Y/5Wbq336+KsQUQuh/5ylyDI2NCLvYOa5Okm3cIim+HH5RCtUCw5BcYgZKeUhg==
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] badblocks: fix infinite loop on ranges of 2^31 sectors or more
X-Lms-Return-Path: <lba+26b1799e5+78d9e3+vger.kernel.org+colyli@fygo.io>
Content-Type: text/plain; charset=UTF-8
Message-Id: <axeZdbvJNgcUL6sA@studio.local>
X-Original-From: Coly Li <colyli@fygo.io>
To: "Mikhail Gavrilenko" <qrutyq@gmail.com>
Cc: <axboe@kernel.dk>, <linux-block@vger.kernel.org>, 
	<zhengqixing@huawei.com>
From: "Coly Li" <colyli@fygo.io>
Date: Tue, 8 Dec 2026 13:47:13 +0800
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207143354.40115-1-qrutyq@gmail.com>
Received: from studio.local ([120.245.64.92]) by smtp.larksuite.com with ESMTPS; Tue, 08 Dec 2026 05:47:16 +0000
Content-Disposition: inline
In-Reply-To: <20261207143354.40115-1-qrutyq@gmail.com>

On Mon, Dec 07, 2026 at 05:33:54PM +0800, Mikhail Gavrilenko wrote:
> _badblocks_clear() and _badblocks_check() walk the requested range in a
> loop and advance it by 'len' on each iteration. 'len' is an int, but it
> is assigned the whole remaining length when the range does not overlap
> any table entry, and the distance to the next entry otherwise. Both are
> sector_t values.
> 
> For a remaining length of 2^31 sectors (1 TiB) or more the assignment
> truncates. The result is either 0, or a negative value that grows the
> remaining length to a multiple of 2^32, which then truncates to 0. From
> that point 'sectors' never decreases and the loop never ends. In
> _badblocks_clear() this happens under write_seqlock_irq(), so the CPU
> spins with interrupts disabled until the watchdog fires.
> 
> The int variables date from the multiple-ranges rewrite, but they were
> not reachable with large values while the 'sectors' argument was an int
> and got truncated on entry. Since commit d301f164c3fb ("badblocks: use
> sector_t instead of int to avoid truncation of badblocks length") the
> argument is a sector_t, so lengths above INT_MAX reach these loops.
> 
> It can be triggered through null_blk configfs by a privileged user:
> 
>   modprobe null_blk nr_devices=0
>   mkdir /sys/kernel/config/nullb/nb0
>   echo "-0-2147483647" > /sys/kernel/config/nullb/nb0/badblocks
> 
> The helpers that return int (front_clear(), front_splitting_clear())
> only return the length of a single table entry, which is at most
> BB_MAX_LEN, so they are fine. The same holds for the other 'len'
> variables in badblocks.c (in _badblocks_set(), insert_at() and
> can_front_overwrite()): they only hold the length of a single table
> entry and cannot truncate.
> 
> Make 'len' a sector_t in both _badblocks_clear() and
> _badblocks_check().
> 
> Fixes: d301f164c3fb ("badblocks: use sector_t instead of int to avoid truncation of badblocks length")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mikhail Gavrilenko <qrutyq@gmail.com>

Although it won't happen in real life, but I agree this fix is good.
This patch looks good for me.

Acked-by: Coly Li <colyli@fygo.io>

Thanks.

Coly Li

> ---
> Affects v6.15 and later.
> 
> Tested with the null_blk reproducer above in a Lima (aarch64) guest
> on v7.4-rc6 with a Fedora 43 config.
> 
> Without the patch, writing "-0-2147483647" hangs the guest.
> With the patch, clears of 2^31-1, 2^31, 2^32, 2^32+5 and 2^40 sectors
> all complete. Setting entries at sectors 100, 5000000000 and 9000000000
> and clearing [0, 2^33) removes exactly the first two.
> 
> The _badblocks_check() change is build-tested only.
> 
> This is independent of the rounding/overflow series for badblocks.c
> from Ramesh Adhikari: that one does not touch the 'len' variables and
> does not fix this hang, which also occurs with bb->shift == 0.
> 
>  block/badblocks.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/block/badblocks.c b/block/badblocks.c
> index ece64e76fe8f..1d7f14c1d747 100644
> --- a/block/badblocks.c
> +++ b/block/badblocks.c
> @@ -1050,7 +1050,8 @@ static bool _badblocks_clear(struct badblocks *bb, sector_t s, sector_t sectors)
>  {
>  	struct badblocks_context bad;
>  	int prev = -1, hint = -1;
> -	int len = 0, cleared = 0;
> +	sector_t len = 0;
> +	int cleared = 0;
>  	u64 *p;
>  
>  	if (bb->shift < 0)
> @@ -1191,7 +1192,8 @@ static int _badblocks_check(struct badblocks *bb, sector_t s, sector_t sectors,
>  	int unacked_badblocks = 0;
>  	int acked_badblocks = 0;
>  	u64 *p = bb->page;
> -	int len, rv;
> +	sector_t len;
> +	int rv;
>  
>  re_check:
>  	bad.start = s;
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> -- 
> 2.49.0
