Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393152;
	b=YKtEnsrqmCzv2Gkfpq2QFVR0MxngFy4Pe9I+zQNlofPZysK2sxXQukKipQaNcAKqfOsU
	 C5rhEhNXEUVHHOzYkY3Y+KdDdh9I8W8B9Wa+QO/1v2OLBrYm4Y3TPGWa1cE6zblROJrx/
	 BJ+CAXkHjHoyR7Hyl9z38/yTTK0p80GPJaNLGhBfM2X4JwU/yFfGcE9QZqdCLDHnBI5hm
	 uKajExvWKuow0W/QStRLo3dcXr+67lKOOhwijoioY7wtpnuJ35xRM4SUUjXBbbLqeUcWH
	 fx2Jt04HlcRzrg1/gpP2xPC7gAQ2NSP5w07HKCOLpkYgMa7gIj/Iy3koUfy54lgZwkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393152;
	h=DMARC-Filter:DKIM-Signature:To:Message-Id:X-Original-From:User-Agent:
	 Cc:From:Mime-Version:References:In-Reply-To:Content-Transfer-Encoding:
	 X-Lms-Return-Path:Content-Type:Subject:Date;
	bh=BUVJ9C2ieTYTL/Zixn11lH+f4ym+0dtnCKisZkPLjmE=;
	b=xdy4+qYbbLmcfFzZuedIGiDf7almykJioncb9+EWhrVM7hw3Kn+o7OdjBq4ZVdeQ+R/r
	 8Dh9UGE9jG66RW5A3fXtSZqYwTGEQH8WwbKMgyHUmofNqkDXH1o1g6oTcmy27OQEQ0YOl
	 NrTmqhhw/02pBFLcw8/W+5kMLPqrjFUDvM/qFU2ibpel8WvOnztvR/EDsVJEaAzA360C1
	 ngNQCBioeW/+vs4PVwblfQ5RRXuY4wTdnQQ/rwf/GYbyb6Ij5cUfVtuh7nT+Wt1Z4FqwC
	 rhacRRahX2e5BiSLgzrCc+li2GlM15TH56NA81k+Y1Gn2lRiYS7ShDM+KpArEMlp69A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VeQd2Moy;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AC9606A31F
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 03:52:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=VeQd2Moy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797393145; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=BUVJ9C2ieTYTL/Zixn11lH+f4ym+0dtnCKisZkPLjmE=;
 b=VeQd2Moy9Z3hd5EyuPyNdDscv/jYLUuaiju742ovXn5pJGh+CbFduKc5SoC8Fin6A5rk8Q
 nBR9GS4aKgUjnp/7MI7i1nvl3NzCGpwD0yy8UGNsYNxjzLRtE31lPFxKEddhI3h9UMJk/Z
 9IkTawGKAb0l/rW15Jm1LaoBKqen6VCA87/eAh6ARQdK6UYQiud/uf5lqjo3f8+rikOxQx
 s9XZ7w67eDTpQLzvExOl8vB1DMWk8IFi7TbaRE+Zy70eeVGt4gYNAGSOUbO+xshvLsTM4/
 7B3SC2Lla5XDKq8yIdbx9/Agr2mwI4pD4FUZU9Y2j8UVxIYmbWSUHt/zfl8zrg==
To: "Bart Van Assche" <bvanassche@acm.org>, <gfs2@lists.linux.dev>, 
	<linux-block@vger.kernel.org>
Message-Id: <55e85f0e-9fc7-4aa8-a389-f365243d3ee1@bytedance.com>
X-Original-From: jiacheng <jiacheng.98@bytedance.com>
User-Agent: Mozilla Thunderbird
Cc: "Andreas Gruenbacher" <agruenba@redhat.com>, 
	"Jens Axboe" <axboe@kernel.dk>, "Tejun Heo" <tj@kernel.org>
From: "jiacheng" <jiacheng.98@bytedance.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <09ee2717-ed87-49d9-8ebf-9d8c5587b13f@bytedance.com> <e1bce40f-b8bf-4791-a906-a7f2cbfceb9a@acm.org>
In-Reply-To: <e1bce40f-b8bf-4791-a906-a7f2cbfceb9a@acm.org>
Content-Transfer-Encoding: quoted-printable
X-Lms-Return-Path: <lba+26b220af8+facd7b+vger.kernel.org+jiacheng.98@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Subject: Re: [BUG] KASAN: slab-use-after-free in bio_associate_blkg_from_css
Date: Wed, 16 Dec 2026 11:52:13 +0800

Hi Bart,

Thanks for taking a look. I agree that the issue appears to be in GFS2=E2=
=80=99s=20
cleanup after a failed mount.

I=E2=80=99ll report this to the GFS2 maintainers and include a link to this=
=20
discussion.

Best,

Jiacheng


On 12/16/26 2:50 AM, Bart Van Assche wrote:
> On 12/14/26 11:56 PM, jiacheng wrote:
>> My understanding is that GFS2 metadata I/O can still reach an
>> old buffer_head->b_bdev after the corresponding loop block device has
>> passed the loop removal checks. The block_device object is then=20
>> reclaimed
>> through the RCU/device release path. When bio_init() associates the new
>> bio with a blkcg, blkg_tryget_closest() dereferences
>> bio->bi_bdev->bd_queue and accesses the freed bdev_cache object.
>>
>> Therefore, this appears to be a block_device lifetime issue exposed by
>> the interaction between GFS2 mount failure/cleanup and loop-device
>> removal, rather than an isolated blk-cgroup problem.
>
> I do not agree. My opinion is that the root cause is in the GFS2
> filesystem. Please report this issue to the GFS2 maintainers.
>
> Thanks,
>
> Bart.
>
> The opinion of an LLM about the root cause of this issue:
> -------------------------------------------------------------------------
> This is not a race between loop_control_remove() and an active mount,=20
> nor a
> blk-cgroup bug. setup_bdev_super() holds an open bdev_file that pins
> bd_openers, BD_INODE(bdev), and bdev->bd_device.kobj, so=20
> LOOP_CTL_REMOVE cannot
> free the current mount's block_device.
>
> Instead, this is a three-part bug across GFS2, mm/truncate.c, and GFS2's
> constructor-backed glock slab cache that carries a buffer_head=20
> referencing a
> previous failed mount's freed block_device into a subsequent mount:
>
> 1. GFS2 accepts an unchecked on-disk block number 0xffffffffffffffff=20
> ((u64)-1)
> =C2=A0=C2=A0 and inserts a folio at index =3D ULONG_MAX:
>
> =C2=A0=C2=A0 Decompressing the GFS2 image in blkg_uaf_poc.c shows sb_bsiz=
e =3D 4096
> =C2=A0=C2=A0 (sb_bsize_shift =3D 12 =3D=3D PAGE_SHIFT, so shift =3D 0) an=
d journal 0=20
> (inode 19,
> =C2=A0=C2=A0 height =3D 2) with metapointers [0x14, 0x15, 0xfffffffffffff=
fff,=20
> 0x17, 0x18].
>
> =C2=A0=C2=A0 During mount, __fillup_metapath() (fs/gfs2/bmap.c) reads
> =C2=A0=C2=A0 dblock =3D be64_to_cpu(*ptr) (0xffffffffffffffff) without bo=
unds=20
> checking and
> =C2=A0=C2=A0 passes it to gfs2_meta_buffer() -> gfs2_meta_read() -> gfs2_=
getbuf()
> =C2=A0=C2=A0 (fs/gfs2/meta_io.c).
>
> =C2=A0=C2=A0 Unlike fs/buffer.c:grow_buffers() (which rejects blocks over=
flowing=20
> loff_t
> =C2=A0=C2=A0 or exceeding MAX_LFS_FILESIZE), gfs2_getbuf() computes
> =C2=A0=C2=A0 index =3D blkno >> shift =3D ULONG_MAX ((pgoff_t)-1) and ins=
erts a=20
> folio at
> =C2=A0=C2=A0 index =3D ULONG_MAX into the glock's embedded address_space
> =C2=A0=C2=A0 (gfs2_glock2aspace(gl)). map_bh(bh, sdp->sd_vfs, blkno) sets=
=20
> BH_Mapped and
> =C2=A0=C2=A0 bh->b_bdev =3D bdev_1 (mount 1's loop0).
>
> =C2=A0=C2=A0 gfs2_submit_bhs() computes bi_sector =3D 0xffffffffffffffff =
* 8 =3D
> =C2=A0=C2=A0 0xfffffffffffffff8 (18446744073709551608), which fails end-o=
f-device
> =C2=A0=C2=A0 validation. This leaves bh mapped (BH_Mapped set, bh->b_bdev=
 =3D=20
> bdev_1) and
> =C2=A0=C2=A0 not uptodate (BH_Uptodate clear). gfs2_jdesc_check() then ca=
lls
> =C2=A0=C2=A0 gfs2_consist_inode() -> gfs2_withdraw() (setting SDF_WITHDRA=
WN) and=20
> fails
> =C2=A0=C2=A0 the mount with -EIO.
>
> 2. truncate_inode_pages_final() fails to remove a folio at index =3D=3D=
=20
> ULONG_MAX
> =C2=A0=C2=A0 on 64-bit:
>
> =C2=A0=C2=A0 When mount 1 tears down the journal inode glock (n:2/13),=20
> __gfs2_glock_put()
> =C2=A0=C2=A0 (fs/gfs2/glock.c) calls truncate_inode_pages_final(mapping) =
->
> =C2=A0=C2=A0 truncate_inode_pages(mapping, 0) ->
> =C2=A0=C2=A0 truncate_inode_pages_range(mapping, 0, (loff_t)-1) (mm/trunc=
ate.c).
>
> =C2=A0=C2=A0 Because lend has unsigned type uoff_t and equals (uoff_t)-1,=
 end is=20
> set to
> =C2=A0=C2=A0 (pgoff_t)-1 (ULONG_MAX), and all three truncation passes mis=
s=20
> ULONG_MAX:
>
> =C2=A0=C2=A0 - Pass 1: find_lock_entries(mapping, &index, end - 1, ...) s=
tops at
> =C2=A0=C2=A0=C2=A0=C2=A0 ULONG_MAX - 1.
> =C2=A0=C2=A0 - Tail partial-folio lookup: __filemap_get_folio(mapping, le=
nd >>=20
> PAGE_SHIFT,
> =C2=A0=C2=A0=C2=A0=C2=A0 ...) performs an unsigned shift on uoff_t, looki=
ng up=20
> 0x000fffffffffffff
> =C2=A0=C2=A0=C2=A0=C2=A0 on 64-bit instead of ULONG_MAX.
> =C2=A0=C2=A0 - Pass 2: find_get_entries(mapping, &index, end - 1, ...) ag=
ain=20
> stops at
> =C2=A0=C2=A0=C2=A0=C2=A0 ULONG_MAX - 1.
>
> =C2=A0=C2=A0 As a result, the folio at index =3D=3D ULONG_MAX (with bh->b=
_bdev =3D=20
> bdev_1) is
> =C2=A0=C2=A0 left behind in gla->mapping.i_pages.
>
> 3. GFS2 skips the non-empty mapping check when withdrawn and recycles the
> =C2=A0=C2=A0 poisoned gfs2_glock_aspace across mounts:
>
> =C2=A0=C2=A0 Immediately after truncate_inode_pages_final(mapping),=20
> __gfs2_glock_put()
> =C2=A0=C2=A0 runs:
>
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (!gfs2_withdrawn(sdp))
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 GLOCK_BUG_ON=
(gl, !mapping_empty(mapping));
>
> =C2=A0=C2=A0 Because gfs2_jdesc_check() set SDF_WITHDRAWN, the check is s=
kipped.=20
> gla is
> =C2=A0=C2=A0 then freed via RCU to gfs2_glock_aspace_cachep, which uses a=
 slab
> =C2=A0=C2=A0 constructor (gfs2_init_gl_aspace_once() in fs/gfs2/main.c).=
=20
> Recycled slab
> =C2=A0=C2=A0 objects are not re-initialized or zeroed, so gla->mapping.i_=
pages=20
> retains
> =C2=A0=C2=A0 the leaked folio (which also stays on the LRU with stale map=
ping/host
> =C2=A0=C2=A0 pointers).
>
> =C2=A0=C2=A0 After mount 1 fails and releases bdev_1, loop_racer runs=20
> LOOP_CTL_REMOVE ->
> =C2=A0=C2=A0 put_disk() -> device_release() -> evict() -> call_rcu(), fre=
eing=20
> bdev_1 in
> =C2=A0=C2=A0 bdev_cache, and LOOP_CTL_ADD creates a new loop0 (bdev_2).
>
> =C2=A0=C2=A0 Mount 2 allocates a struct gfs2_glock_aspace in gfs2_glock_g=
et(),=20
> receives
> =C2=A0=C2=A0 the recycled gla (which clears mapping->flags without resett=
ing=20
> i_pages),
> =C2=A0=C2=A0 and looks up blkno =3D 0xffffffffffffffff in gfs2_getbuf().
> =C2=A0=C2=A0 __filemap_get_folio() returns the stale folio from mount 1;=
=20
> buffer_mapped(bh)
> =C2=A0=C2=A0 is already true, so map_bh() is skipped and bh->b_bdev still=
 points=20
> to the
> =C2=A0=C2=A0 freed bdev_1. Because !buffer_uptodate(bh), gfs2_meta_read()=
 calls
> =C2=A0=C2=A0 gfs2_submit_bhs() -> bio_alloc(bh->b_bdev, ...) ->=20
> blkg_tryget_closest(),
> =C2=A0=C2=A0 which dereferences bio->bi_bdev->bd_queue (offset 24 in stru=
ct=20
> bdev_inode)
> =C2=A0=C2=A0 and triggers the KASAN slab-use-after-free in bdev_cache.
