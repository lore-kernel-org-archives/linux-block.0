Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360655;
	b=EuIrGLF85dyzBg75ivNZhYHfCQzF05HO0sM5EryO1cqOfyXumg4OGtuvDZdAcq1UH+Uq
	 Sd35WwlbdB4BgAn6ey24bPdEN3Kep3nMeqzXt4q7dnECAmm1Ox1UkJpEI5YObfSzaGYSg
	 FLWHEwp1/SDV4elnCpBkVzZse6TylsuN/iEI3amo1SoY7D7rpAc93doyvwNlnDHQlCjUH
	 lax/VrIhYE1ezbHEHXih6DM86xGx/hIsPr8gE9OGBVDQ0/0/dFBGV9f3HWysOnEa+nbSa
	 s83F84SdVhEIRd73sXFa9VPnanpkvoZGNV97NnJBhYwH28qlDjNpNF2kr6gj2lUHSWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZUCx5sUJHRC5hTF51N0bb+FY0xtj8an40LpaIwLJImE=;
	b=ODAjSNpFxRnRZlBg1T8sVY2cqKFffjwX0f44K5gRxohrfP/PcA+lhd+H7h9dv3aVIvGK
	 gWKKAPscjnILI+3dY7yhYwpjRuDsH5ec/gS8KdJmPjmawHXMJtQN+ipwtQ6mnBrHl3Kt5
	 SLOUtfSzljYdcUD2UqW+mGT1iHqu/RK46TMuO3OjPkjJtIwGARtIfJxpvb9tiDs6FzBJz
	 TLCwb3g4axro10Bxy2Ur+6eMt6NTsEk9YFCYb4cqXg25eBW8xKwTSgQX6h4yCmStyzFAT
	 LiYXFZd7OdbHRbKm5r2R/DPh0SdncSb3br9e9KfHpA65WEgIPRmMV8jFj6cT4uONRng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="WKRu/kgX";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FF3606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 18:50:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0FF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=WKRu/kgX
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jpmMy2cBgzlfhPS;
	Tue, 15 Dec 2026 18:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797360649; x=1799952650; bh=ZUCx5sUJHRC5hTF51N0bb+FY
	0xtj8an40LpaIwLJImE=; b=WKRu/kgXho7W9p/RtPirTqahv1qzYMX5BIYJ4n2x
	uyip1EUIlU7nAW8Qciuyzj+SSOaU/wsHSWsmfwe2qLaKQLqrIwAWWjqXpfyILDpi
	DA/v1LG7gulLjYyBftsWqc9922WmNNSQRQGNWLKsoO5a1GtbLzrGspd0dGgZeP/u
	vVxXKi/W0mYaFaANNkcGSiS8jJx00Uyznmis7Osdd7QVcDVwkIngxIEs1XEwMX5Q
	Iti+0fLYBabO1g+7WfhfInd5qA1Vc7Qt5GD4VS15FC4XV8+aDDNPcNMJFLnoAEJM
	ZbI35zign4epw1Kmtx5zagrqnyhgoT8Xu0Btuiq++0jccA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Lr4DUVsSXQof; Tue, 15 Dec 2026 18:50:49 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jpmMs1GmyzlfhQ3;
	Tue, 15 Dec 2026 18:50:49 +0000 (UTC)
Message-ID: <e1bce40f-b8bf-4791-a906-a7f2cbfceb9a@acm.org>
Date: Tue, 15 Dec 2026 10:50:48 -0800
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] KASAN: slab-use-after-free in bio_associate_blkg_from_css
To: jiacheng <jiacheng.98@bytedance.com>, gfs2@lists.linux.dev,
 linux-block@vger.kernel.org
Cc: Andreas Gruenbacher <agruenba@redhat.com>, Jens Axboe <axboe@kernel.dk>,
 Tejun Heo <tj@kernel.org>
References: <09ee2717-ed87-49d9-8ebf-9d8c5587b13f@bytedance.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <09ee2717-ed87-49d9-8ebf-9d8c5587b13f@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 11:56 PM, jiacheng wrote:
> My understanding is that GFS2 metadata I/O can still reach an
> old buffer_head->b_bdev after the corresponding loop block device has
> passed the loop removal checks. The block_device object is then reclaimed
> through the RCU/device release path. When bio_init() associates the new
> bio with a blkcg, blkg_tryget_closest() dereferences
> bio->bi_bdev->bd_queue and accesses the freed bdev_cache object.
> 
> Therefore, this appears to be a block_device lifetime issue exposed by
> the interaction between GFS2 mount failure/cleanup and loop-device
> removal, rather than an isolated blk-cgroup problem.

I do not agree. My opinion is that the root cause is in the GFS2
filesystem. Please report this issue to the GFS2 maintainers.

Thanks,

Bart.

The opinion of an LLM about the root cause of this issue:
-------------------------------------------------------------------------
This is not a race between loop_control_remove() and an active mount, nor a
blk-cgroup bug. setup_bdev_super() holds an open bdev_file that pins
bd_openers, BD_INODE(bdev), and bdev->bd_device.kobj, so LOOP_CTL_REMOVE 
cannot
free the current mount's block_device.

Instead, this is a three-part bug across GFS2, mm/truncate.c, and GFS2's
constructor-backed glock slab cache that carries a buffer_head referencing a
previous failed mount's freed block_device into a subsequent mount:

1. GFS2 accepts an unchecked on-disk block number 0xffffffffffffffff 
((u64)-1)
    and inserts a folio at index = ULONG_MAX:

    Decompressing the GFS2 image in blkg_uaf_poc.c shows sb_bsize = 4096
    (sb_bsize_shift = 12 == PAGE_SHIFT, so shift = 0) and journal 0 
(inode 19,
    height = 2) with metapointers [0x14, 0x15, 0xffffffffffffffff, 0x17, 
0x18].

    During mount, __fillup_metapath() (fs/gfs2/bmap.c) reads
    dblock = be64_to_cpu(*ptr) (0xffffffffffffffff) without bounds 
checking and
    passes it to gfs2_meta_buffer() -> gfs2_meta_read() -> gfs2_getbuf()
    (fs/gfs2/meta_io.c).

    Unlike fs/buffer.c:grow_buffers() (which rejects blocks overflowing 
loff_t
    or exceeding MAX_LFS_FILESIZE), gfs2_getbuf() computes
    index = blkno >> shift = ULONG_MAX ((pgoff_t)-1) and inserts a folio at
    index = ULONG_MAX into the glock's embedded address_space
    (gfs2_glock2aspace(gl)). map_bh(bh, sdp->sd_vfs, blkno) sets 
BH_Mapped and
    bh->b_bdev = bdev_1 (mount 1's loop0).

    gfs2_submit_bhs() computes bi_sector = 0xffffffffffffffff * 8 =
    0xfffffffffffffff8 (18446744073709551608), which fails end-of-device
    validation. This leaves bh mapped (BH_Mapped set, bh->b_bdev = 
bdev_1) and
    not uptodate (BH_Uptodate clear). gfs2_jdesc_check() then calls
    gfs2_consist_inode() -> gfs2_withdraw() (setting SDF_WITHDRAWN) and 
fails
    the mount with -EIO.

2. truncate_inode_pages_final() fails to remove a folio at index == 
ULONG_MAX
    on 64-bit:

    When mount 1 tears down the journal inode glock (n:2/13), 
__gfs2_glock_put()
    (fs/gfs2/glock.c) calls truncate_inode_pages_final(mapping) ->
    truncate_inode_pages(mapping, 0) ->
    truncate_inode_pages_range(mapping, 0, (loff_t)-1) (mm/truncate.c).

    Because lend has unsigned type uoff_t and equals (uoff_t)-1, end is 
set to
    (pgoff_t)-1 (ULONG_MAX), and all three truncation passes miss ULONG_MAX:

    - Pass 1: find_lock_entries(mapping, &index, end - 1, ...) stops at
      ULONG_MAX - 1.
    - Tail partial-folio lookup: __filemap_get_folio(mapping, lend >> 
PAGE_SHIFT,
      ...) performs an unsigned shift on uoff_t, looking up 
0x000fffffffffffff
      on 64-bit instead of ULONG_MAX.
    - Pass 2: find_get_entries(mapping, &index, end - 1, ...) again stops at
      ULONG_MAX - 1.

    As a result, the folio at index == ULONG_MAX (with bh->b_bdev = 
bdev_1) is
    left behind in gla->mapping.i_pages.

3. GFS2 skips the non-empty mapping check when withdrawn and recycles the
    poisoned gfs2_glock_aspace across mounts:

    Immediately after truncate_inode_pages_final(mapping), 
__gfs2_glock_put()
    runs:

        if (!gfs2_withdrawn(sdp))
            GLOCK_BUG_ON(gl, !mapping_empty(mapping));

    Because gfs2_jdesc_check() set SDF_WITHDRAWN, the check is skipped. 
gla is
    then freed via RCU to gfs2_glock_aspace_cachep, which uses a slab
    constructor (gfs2_init_gl_aspace_once() in fs/gfs2/main.c). Recycled 
slab
    objects are not re-initialized or zeroed, so gla->mapping.i_pages 
retains
    the leaked folio (which also stays on the LRU with stale mapping/host
    pointers).

    After mount 1 fails and releases bdev_1, loop_racer runs 
LOOP_CTL_REMOVE ->
    put_disk() -> device_release() -> evict() -> call_rcu(), freeing 
bdev_1 in
    bdev_cache, and LOOP_CTL_ADD creates a new loop0 (bdev_2).

    Mount 2 allocates a struct gfs2_glock_aspace in gfs2_glock_get(), 
receives
    the recycled gla (which clears mapping->flags without resetting 
i_pages),
    and looks up blkno = 0xffffffffffffffff in gfs2_getbuf().
    __filemap_get_folio() returns the stale folio from mount 1; 
buffer_mapped(bh)
    is already true, so map_bh() is skipped and bh->b_bdev still points 
to the
    freed bdev_1. Because !buffer_uptodate(bh), gfs2_meta_read() calls
    gfs2_submit_bhs() -> bio_alloc(bh->b_bdev, ...) -> 
blkg_tryget_closest(),
    which dereferences bio->bi_bdev->bd_queue (offset 24 in struct 
bdev_inode)
    and triggers the KASAN slab-use-after-free in bdev_cache.
