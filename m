Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220802;
	b=1+rP14MpvGJVTsCtNLHvdjwL+kYJID+2kDWS/GXTfL25RKKQWSyykOW2n0ohcy7DQUMl
	 VXVDouE0IB7X6Tg77exQ+3K6VcMinLG7ncv8cdk7G4i3zvomGU2fNNILxWIYhbtwjQFXm
	 ZaBkafaDCRrz59yGdCbnbyVP+aCrnLg27bXxsRCFR9xVV/6w1D4a+VAxEdJEW/kB+mD0z
	 Epuy67p68h9W8LRWMTFMS346vDxBgadt/3bAdhTNXaHf4R/EaIgoqRnXIn9ZAcYv38heV
	 l3p64K9gdrGF0kL2GXRdGVvi8nkeuiJmh4JmIzZJkQ26BjxCL2k5+eQjh1ImHrKFamA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=1oNvHdhcU9epfUURShwhyhR+dPh6HQJxViHFrzvxYVM=;
	b=MU+rPgnpHdS0beAtWivcqK7/jE99f7Qi0vewv2X4OV8j+g3nxLTdWLUTAplET3pRJkOD
	 LLUxWKiSjhbmGRj6AHey5HgguKnxHkkItmo0VTMklrLAl+WLyE7W0boeeNnvzbg958P6D
	 hUtEz6I/jLzesHry1lL1ASY6RcuIiNuYoZ42OzDrMDAteMLojj71cCZj7YR/SeJd/wFky
	 QtpcjliH/j5oCItatWxveSnaOEM43CElvS2t8WkyLTsVeAjJAIPE7CHJNe6WMajWpoLlX
	 emFosriGrmiaKp/p28Zx+EKgVMLkr/z4sMW3r7PbnbyD3y5Yu9vO7uPKCBUQ36USomw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=oLNyHePT;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487B1606A322
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 17:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 487B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=oLNyHePT
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2276956f8f.1
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 09:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220799; x=1798825599; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:mail-followup-to
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oNvHdhcU9epfUURShwhyhR+dPh6HQJxViHFrzvxYVM=;
        b=oLNyHePTl1y/3tgWak3DbS577wBHlTDZnFFUDHigGBE0yUUxNQKZbJinaZf7NrLBWK
         TsXOy/3QYXwlI7SKspjUbZIyk8jdlszQgxQEN2R99WysY7uomppQKp7MVdlHIpT/aTic
         loEo2e7Dl95wKXoBcX3H3PDwiWT6TAK5jXldqGKn5dDLHU2dOJEEcszR7kPxgW9rnpcK
         YPofdeHRf5uT5sNMyQF8K+2+5bGqDbSKJheNLjslQEZhngjttf9ycmFaX32jY6ew+Wn4
         JK3cOpSa4MloDqvJXS7isRL2zjEMNfUhL/rE51IwJzgfpVlyvVHOZYf6TeSuWjQSkkCD
         HYDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220799; x=1798825599;
        h=content-disposition:content-type:mime-version:mail-followup-to
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1oNvHdhcU9epfUURShwhyhR+dPh6HQJxViHFrzvxYVM=;
        b=LE70n4vcI6qjEITRnw2KOvozZnEVVV1e7O8CjEzzRFihTweUMlC7b4hs3FV/pdWit7
         R8+bgXOc+kQzwe0A5CQHwh1eZDfGESok8pRnip1PQ97gN6oVX95KVsj7MdXnRANAhc4I
         AHgV6FWnw8cLEfu6RFFReQ83QGsZxtb6D03QxeNf3g4rScZdxpjK9RNgwcum5k2iOkMs
         RpZSA7nF0rjSYVhghrp+gqgmPnkwYxElNJ5a/Xc3uhep1b+thziJbbTmmlPyMwc/KgFA
         YlAIpKXsKLEwNoaeEy95bIHBNwA63h/02C+Kwl8Y4NTRYPpdKw2Uan5QOMZE07rH+B+I
         peuA==
X-Gm-Message-State: AB4q+uGyEYX536gt2p+8A2XiGxHWv1QVv/FD/ZJ7gUYEihQrjZzNJ5xo
	zD4WIu+HSSc/GAYBV83WqqfRtWQxJic6UVNVUmN0s8DQMAr+coamY+hS72N9XYp4CAs=
X-Gm-Gg: AZFdTZcJ3Pv+4lhvf1yZU4JpAU4eBXSeONBCCJu3rDe733UrBPeg8MVVb1Kx4rcgCXe
	19Hv4A7yL/IqVSjMXbDCIoID0JGRB4gIGYCFmKhJaSM9zgx+H7DvE/VJnTqbncr5vUH6/3BIQmd
	0nNUvZQkmL9tJI13ZJKuiBb2MaafvQcLOxPEsFQhR9kkDQPp+y5582MG5poNRPPi+P7tiRUWPnV
	RE2YDUabmHzpJdN6q+z45ZYNdF1YMxqZOBOxd1Axi3C+NHRBvYnrYYU0P5SLkx5mQEJRMj5wmww
	zIqvdWWJdBqUq8S/A/CY+0wYoycOHQeAIOB7jI6p1nAVXd0Kcjpv043nt10p6e9eyebFgXaagTo
	Q5IOsScW2zBf9kiY5niENRSoHgQsQ8r0+aWQjNq0neQ9tF20r0bPkLKmL+c3KLGCQxRcZagYRpF
	W+BfguQ0dzCfGeyWFv3UDaz5sKl2RIMe06G3YOJNJmhqNXZWo3WJccB0nHXLLQ59+CdvMOzBIdC
	u8gRFQ4iZ0dnBU1mdecj9iiu9JyfWjN+gl+BgkaTjtgVj8TUOFYKOsmrznMjgcDXAokxl7DczqZ
	BZjJbbONp94yh6jkVsHZCsbnDz9+J+sjzTBnKgwmNkgAC8i0XiywPQLo/RZD373mEi7HaHHd/Ue
	ZrRYY8yBmKDJXWWpPVQ4ZWEp4NXXhd8+CbDYge0g0BUE=
X-Received: by 2002:a05:6000:1a8c:b0:4ee:ea59:1d49 with SMTP id ffacd0b85a97d-4effbcc8debmr20142757f8f.32.1798220798605;
        Fri, 25 Dec 2026 09:46:38 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm36010996f8f.37.2026.12.25.09.46.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:46:38 -0800 (PST)
Date: Fri, 25 Dec 2026 18:46:36 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 0/9] block: support SEEK_DATA and SEEK_HOLE on block
 devices
Message-ID: <cover.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

lseek(SEEK_DATA/SEEK_HOLE) on a block device returns -EINVAL. Tools
that copy, back up or compare block devices therefore read every byte,
also the unallocated ranges of a thin device or of a loop device over a
sparse file. cp, qemu-img and backup tools already use SEEK_DATA on
files; with this series they can use it on block devices too.

In-kernel consumers can use the same information. One example is a
replication driver that skips unallocated ranges during a resync
(DRBD is going to make use of it; not part of this series).

This series adds an opt-in ->seek_hole_data() callback to struct
block_device_operations and the exported helper bdev_seek_hole_data()
for lseek and for stacked drivers. It implements the callback for loop,
device-mapper (dm core, dm-linear, dm-zero, dm-thin) and memory-backed
null_blk. The last patch changes how loop reads past the end of its
backing file; it is separable, see below.

Semantics
=========

- A hole is a range that reads as zeroes and has no storage allocated.
  A driver reports a hole only if both hold. Everything else is data.
- A driver may report less hole than exists, never more. Holes are
  rounded to the driver's allocation unit in that direction.
- The answer includes every write that completed before the call.
  blkdev_llseek() writes back dirty page cache of the block device from
  the start offset before it asks the driver, so a completed buffered
  write is not reported as a hole.
- An offset at or past the end returns -ENXIO for both SEEK_DATA and
  SEEK_HOLE, and SEEK_DATA without data after the offset returns -ENXIO,
  as on filesystems. Partitions work without driver code; the helper
  translates and clamps the offsets.
- A device without the callback, and a dm table without a hole-aware
  target, fail with -EOPNOTSUPP; before this series every block device
  returned -EINVAL. Userspace can tell "not supported" from "no holes"
  and from an invalid whence. A stacked driver treats such a device as
  all data.
- The file position of the block device's backing file (loop) does not
  change; loop opens a private struct file for the query.
- The block layer does not enter the request queue around the callback,
  as for ->report_zones(), so a driver may send requests to its own
  queue to answer the query (nbd, SCSI GET LBA STATUS in the future).

Patches
=======

1  block core: callback, helper, blkdev_llseek(), page cache writeback
2  loop: ask the backing file
3  dm core: walk the live table, target_type->seek_hole_data(),
   dm_bdev_seek_hole_data() for targets that forward to a device.
   If no target in the table has the callback, lseek() returns
   -EOPNOTSUPP; otherwise a target without the callback is data
4  dm-linear: forward to the underlying device
5  dm-zero: the whole target is a hole
6  dm btree: dm_btree_find_next_absent(), so that SEEK_HOLE over a long
   mapped range does not need one btree lookup per block
7  dm-thin: unmapped blocks are holes; external origin is forwarded
8  null_blk: unwritten blocks of memory-backed, non-zoned devices
9  loop: reads past the end of the backing file return zeroes, and
   SEEK_HOLE reports that range as a hole

Routing: patches 3 to 7 depend on patch 1. I would like to route the
whole series through the block tree, with acks from the device-mapper
maintainers for patches 3 to 7. If you prefer another split, please
tell me how. The series is based on block/for-next 16fe2ed4af0f
("Merge branch 'block-7.5' into for-next").

Loop reads past the end of the backing file (patch 9)
=====================================================

Patch 9 changes loop I/O and is separable: drop it if you do not want
the change. Patch 2 then keeps reporting that range as data.

A read between the end of the backing file and the end of the loop
device fails with an I/O error. This range exists when the backing
file shrinks after setup. Before v6.15 that was true only for direct
I/O; buffered mode returned zeroes. Commit
f2fed441c69b ("loop: stop using vfs_iter_{read,write} for buffered I/O")
moved buffered reads onto the direct I/O completion path, and its
message does not mention this change. The EIO itself comes from
f9de14bc7e7a ("loop: handle short DIO reads"), which needed a way to
end a read that makes no progress. Commit
306df0716aa2 ("loop: zero fill bio instead of return -EIO for partial read")
argued earlier that reading past the end should return zeroes, not -EIO.

Patch 9 treats that range as if the backing file were sparse up to the
device size: a read at or past the backing file's end-of-file
completes successfully with zeroes. Real I/O errors from the backing
file still propagate, and loop still zero-fills the buffer on every
failed or short read, so stale memory never reaches the reader (the
information leak that 306df0716aa2 fixed). A write that makes no
progress still fails, as it did since 59c18a860a42 ("loop: retry short
writes"). Writes past the end already succeed and extend the backing
file. With patch 9, SEEK_HOLE reports the range as a hole;
without it, patch 2 reports it as data, which is correct
under both behaviours.

One case is left: if the backing file shrinks to a size that is not a
multiple of 512 bytes, a read request that crosses the new end still
fails, because 59c18a860a42 rejects unaligned completions. SEEK_HOLE
reports the hole from the exact end of the file, so the last partial
sector is reported as a hole, but a read of that sector fails.
I felt that to be too obscure to fix, but I can round this up
to the next sector, or let the read succeed, if you prefer one of them.

Prior art
=========

- Stefan Hajnoczi, "[RFC 0/9] block: add llseek(SEEK_HOLE/SEEK_DATA)
  support", 2024-03-28,
  https://lore.kernel.org/all/20240328203910.2370087-1-stefanha@redhat.com/
  This series is written independently, but its review by Eric Blake
  was the checklist: -ENXIO at the end, a dm walk that does not skip
  targets, bounded target callbacks, no f_pos side effect in loop, and
  "unmapped" is not the same as "reads as zero". In addition, this
  series handles the block device page cache and adds an efficient
  SEEK_HOLE for dm-thin.
- OpenVZ, find_hole() in block_device_operations, 2023-07,
  http://lists.openvz.org/pipermail/devel/2023-July/080678.html

Testing
=======

blktests cases, to be sent separately to the blktests project:
one for loop, two for dm and one for null_blk.
They cover sparse maps, offsets and partitions, unflushed buffered writes,
stacking (loop on loop, linear on thin), discard, dm-thin external origins,
zero targets, a dm table without a hole-aware target, and null_blk bad blocks
and write cache.
Past the end of a truncated backing file, the loop case checks that the answer
agrees with what a read does there, with or without patch 9.
The loop, dm and block groups of blktests pass in a qemu guest with KASAN
and lockdep enabled, except block/001 and block/022: both time out for me
waiting for the udev queue there, with and without this series.
block/011 was not run.
A man-pages patch for lseek(2) follows when the interface is agreed.

Tool use
========

The patches, the tests and this text were written with Claude Code,
an LLM coding assistant, over several sessions, from a plan with my
decisions on interface, semantics and scope. The patches carry an
Assisted-by: tag.

Possible follow-up work
=======================

- An ioctl that returns several extents in one call.
- A query that does not move the file position (a "SEEK_PEEK" modifier,
  Eric Blake's idea); this would be useful for files as well.
- Report the discard state of real devices (SCSI GET LBA STATUS, NVMe
  LBA status).
- More drivers: nbd (needs structured replies and
  NBD_CMD_BLOCK_STATUS), ublk, zram (?), ...

Lars Ellenberg (9):
  block: support SEEK_DATA and SEEK_HOLE on block devices
  loop: report holes of the backing file with SEEK_DATA and SEEK_HOLE
  dm: support SEEK_DATA and SEEK_HOLE
  dm-linear: report holes of the underlying device
  dm-zero: report the target as a hole with SEEK_DATA and SEEK_HOLE
  dm btree: add dm_btree_find_next_absent()
  dm thin: report unmapped blocks with SEEK_DATA and SEEK_HOLE
  null_blk: report unwritten blocks with SEEK_DATA and SEEK_HOLE
  loop: read the range past the end of the backing file as zeroes

 block/bdev.c                          |  56 ++++++++++++
 block/fops.c                          |  26 ++++++
 drivers/block/loop.c                  |  67 +++++++++++++--
 drivers/block/null_blk/main.c         | 117 +++++++++++++++++++++++++-
 drivers/md/dm-linear.c                |  16 +++-
 drivers/md/dm-thin-metadata.c         |  34 ++++++++
 drivers/md/dm-thin-metadata.h         |  15 ++++
 drivers/md/dm-thin.c                  |  90 +++++++++++++++++++-
 drivers/md/dm-zero.c                  |  10 ++-
 drivers/md/dm.c                       |  90 ++++++++++++++++++++
 drivers/md/persistent-data/dm-btree.c |  70 +++++++++++++++
 drivers/md/persistent-data/dm-btree.h |   7 ++
 include/linux/blkdev.h                |   3 +
 include/linux/device-mapper.h         |  14 +++
 14 files changed, 604 insertions(+), 11 deletions(-)


base-commit: 16fe2ed4af0fd09d033ebe1a07f4160ad72881e3
-- 
2.53.0

