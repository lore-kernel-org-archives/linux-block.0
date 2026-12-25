Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220807;
	b=b4mNE0NYzs/bI7QSL5eRRhVkzFU1AH2EceMzt+FiadwcBV2JXIlNa81khtYTGGeBaW3F
	 DrTWCyAL8zA/MzY/xuOvi/vmnNVbWJLVUede+EtA2f0na/4EQZu0bIKBYKIVVehnLtVPn
	 00iKq0ca4GAJFbaarzgm0bBcosk1lbubVpOmQ6ep5+AcWJ4zhspsBlqJKlRtwYxI65Ke8
	 T4v2AtUmNukrq7gDzLrH7ddnv7bZ5KTPnVbP5mnx30nuD4gFoq+g2sgB7hkXbTGlNA4ov
	 OsnQsus0BLhZUwd3u4jzvZLdijCmPvucD9dMgO48X+2hyREjNcifQlAVIYRUoFr5+Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YkM8MXFWkgUBuN/FbSh64hqJ38Crna3x2DYnEvsobIc=;
	b=YROdIVeIqCx92Rj1yub7QhVYEDoxNJlmdHvrGoxzjk7F4EywEXQoqKBhCZvG3ch+3Qyy
	 RC5WPAk1oFjTLLXbGuVEyb0CQ1yEhlQLKPFvL/Gxhbb/1V8zwBr/DomNBNK0p+qbv16/G
	 Q7YwuSKR0VV5Py6HHrXP6U7zJ8MxtXwKyqfWh3dsYewWSv6Tq9dUT/W/HuM0zDhjSRS7m
	 dAjBIJNFfHatWbu1ln7NKAkj9Skoev8kccxyJgQuD430h0O9cZtTnjSaaalqq3Q8O53ys
	 DDmr0+v2fYtQoaQ/tA04rhCfdbJzP96I/0/oLagVK1aJa0HPWZtGcw+OAsNP9k5LjTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=GBctj2Mb;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9242606A320
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 17:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9242606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=GBctj2Mb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so33124725e9.3
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 09:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220805; x=1798825605; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkM8MXFWkgUBuN/FbSh64hqJ38Crna3x2DYnEvsobIc=;
        b=GBctj2Mbhl8ox0hOLsai/MgubPnOnuMebT+GFjx5Xp0Wsenn0yTberJGzrIrJT+gI5
         WNa2qiTR2p89lYCG8ylhGk/mgCcT01Vti09FytTUqJPjqWA6FcBIQAlXEWjJme50ePPQ
         u1449iSvYnI3fs39yTdnFMU8zFa6PUMs3oNBL4zgD/ahG1ihLuU3g8ljDDkpPIZGBABv
         yCEdr9W+GECYbOZht2Q0rBQ5J/9XMnTCM+j652Oc7URymLqzf5LReUtlG21vbwM2weI2
         6u+IgUAcGP9KYyVQ0b8ba+N7G/1Mq8lCc5xrMy09nrCpBPUTCPIOgfLTumyUDiMO+ZBZ
         WEMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220805; x=1798825605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YkM8MXFWkgUBuN/FbSh64hqJ38Crna3x2DYnEvsobIc=;
        b=D0eCywlLBgxNVUtOaJEuKk5V25iX7TZh5eHJRN2Hjc5o8Q316xkoP1UvZcFl4MsfTo
         +3M4uDVGfO3E2kto/LIDwYhc8Oobf0yyDxQisfUPOi0HuBB8zVm6CFmaFzcB/Df/Bh5h
         p/8w6JW/qxTL90uX3L9352wCCidos2HMLDqQPd1cfXYCqm9kZk9f/GRcqvfYg1rmXpkH
         Ux7jpDbYtGA9Huy6OssONckl/TJ5N8QGXEZzkkOOepzzLlll0afAtaH3Vec4SDGL2o1S
         Db/5DUPmfMFuC7dt07DFntkuzD8YaSDCQzd2DgaU1iPzI3A1LSczVSpKbK54nLVNdhwD
         gJDw==
X-Gm-Message-State: AB4q+uHRu4fgazes5yU0mfelE3hYpF8oGNeZWANU/lIndqsj2pNTVTdK
	w8cQex4jgtRLWjFiv7YPld2gjJ5MFBCLCVhuA/P+87SUF+X3u99hkQtkp6OtLc98n54=
X-Gm-Gg: AZFdTZe3M8HRmKZxlFbX5B7DhcJNPKkprsTizqRYy1BEEd8Yzbg7hQGU7lWEK0SLFH1
	yd26mVR3/zYxwmewjti5vaIdi5Ku/46cTxR9lzrETar5c/fll8ZyvF7VJeTQxGnAWa6SCyd3TJu
	XdwNIANRfn2apAZl4/mlhnPkAMP/Wc7395WqADdcBbKgemc/FgaLEYEzHsJYPRfkzKjhxDItR91
	4WhzTmES9YN9UmPARU9QF+fUBUEUxEYQFizilYuJEcE5HOn9GYzQBZfZ6CaHriYL81nyRKWUYvE
	CNK465D8bjuorJ2v/61moCQrYb9e4Hs0Z4WIT2Wzb9WC+V4V4NQAXsAiXB1+BKWHtr/hYw3rt41
	X1uDKBYLQIxinbx5Jf3kbRn5P098M71lEk0CSAvOg8NvLkY2/OzBqPlEGcz2U4PtHhBye0dnUDR
	+N3Gd1N3Iuo6sUtWX8VjlCYjq3skGqO/6VUG1bYlQPGw7lNS0vsn3c6XDVsk4MHca8XXyKB/+Um
	gpXiGxZQVhb1MEKVgQXIOCIsC6Mq45Wb1Aoqyz9H6gzuQTx8hfrRfzV+IvZ0qlOWYQ7I1cD6PId
	sYsxBZ1S1SH7k0OI8vtjsPfGBdL61xLLQo9AL+oRFTL2PDjxSFzcNodI54mzGV9rLq0Jut6glyn
	PkdcOj7GvVVqoYCRHLENZ9A==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr182107495e9.9.1798220805227;
        Fri, 25 Dec 2026 09:46:45 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm501972165e9.3.2026.12.25.09.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:46:44 -0800 (PST)
Date: Fri, 25 Dec 2026 18:46:43 +0100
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
Subject: [RFC PATCH 1/9] block: support SEEK_DATA and SEEK_HOLE on block
 devices
Message-ID: <20f5b21075a420de4f2ecd187468b0767d9c116f.1798220518.git.lars.ellenberg@linbit.com>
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
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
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
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

lseek(SEEK_DATA/SEEK_HOLE) on a block device returns -EINVAL, so tools
like cp and qemu-img copy every byte of a thin or file-backed device.
Drivers such as loop and dm-thin know which ranges are unallocated.

Add ->seek_hole_data() to struct block_device_operations, and the
exported helper bdev_seek_hole_data() for lseek and stacked drivers.
The helper maps partition offsets to disk offsets, clamps the answer to
the partition, and returns -ENXIO at or past the end, as filesystems do.
A hole must read as zeroes and have no storage allocated; a driver may
report less hole than exists, never more.

blkdev_llseek() writes back dirty page cache from the start offset
before it asks the driver, so that a completed buffered write is not
reported as a hole. It keeps the mapping's error state for fsync.
Asking only the page cache for the hole range found by the driver would
avoid the writeback, but needs a retry loop for SEEK_HOLE.

A device without the callback returns -EOPNOTSUPP instead of -EINVAL.
Userspace can tell "not supported" from "no holes" and from an invalid
whence, and a stacked driver gets the same code from the helper.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 block/bdev.c           | 56 ++++++++++++++++++++++++++++++++++++++++++
 block/fops.c           | 26 ++++++++++++++++++++
 include/linux/blkdev.h |  3 +++
 3 files changed, 85 insertions(+)

diff --git a/block/bdev.c b/block/bdev.c
index 09fb3ea7da49..cb38c1d133c0 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -156,6 +156,62 @@ int bdev_validate_blocksize(struct block_device *bdev, int block_size)
 }
 EXPORT_SYMBOL_GPL(bdev_validate_blocksize);
 
+/**
+ * bdev_seek_hole_data - find the next hole or data in a block device
+ * @bdev:	block device to query
+ * @pos:	byte offset into @bdev to start the search at
+ * @whence:	%SEEK_DATA or %SEEK_HOLE
+ *
+ * A hole is a range that reads as zeroes and has no storage allocated.
+ * Everything else is data. The driver may report less hole than exists, but
+ * never more. The answer includes all writes that completed before the call.
+ * Writes in the page cache of @bdev that are not yet written back are not
+ * seen; the caller has to write them back first if it needs them.
+ *
+ * The file position of @bdev, or of any file the driver uses, does not change.
+ *
+ * Drivers implement ->seek_hole_data() in &struct block_device_operations.
+ * It works on whole-disk offsets: @pos is checked to be inside the disk, and
+ * a return value at or past the disk size means "nothing found before the
+ * end". It may sleep. A driver loop that can cover a large range checks
+ * fatal_signal_pending() and returns -%EINTR. The block layer does not enter
+ * the request queue around the call, so the driver may send requests to its
+ * own queue to find the answer. As for the other block_device_operations, the
+ * driver keeps the data it uses valid until ->free_disk(), or protects it
+ * itself.
+ *
+ * Return: the offset of the first data (%SEEK_DATA) or hole (%SEEK_HOLE) at or
+ * after @pos. With %SEEK_HOLE and no hole before the end of @bdev, the size of
+ * @bdev. -%ENXIO if @pos is outside of @bdev, or with %SEEK_DATA if there is
+ * no data at or after @pos. -%EOPNOTSUPP if the driver does not report holes;
+ * a stacked driver then treats the range as data. Other negative errors come
+ * from the driver.
+ */
+loff_t bdev_seek_hole_data(struct block_device *bdev, loff_t pos, int whence)
+{
+	struct gendisk *disk = bdev->bd_disk;
+	loff_t start = (loff_t)bdev->bd_start_sect << SECTOR_SHIFT;
+	loff_t size = bdev_nr_bytes(bdev);
+	loff_t ret;
+
+	if (whence != SEEK_DATA && whence != SEEK_HOLE)
+		return -EINVAL;
+	if (!disk->fops->seek_hole_data)
+		return -EOPNOTSUPP;
+	if (pos < 0 || pos >= size ||
+	    start + pos >= bdev_nr_bytes(disk->part0))
+		return -ENXIO;
+
+	ret = disk->fops->seek_hole_data(disk, start + pos, whence);
+	if (ret < 0)
+		return ret;
+	ret = max(ret - start, pos);
+	if (ret >= size)
+		return whence == SEEK_DATA ? -ENXIO : size;
+	return ret;
+}
+EXPORT_SYMBOL_GPL(bdev_seek_hole_data);
+
 int set_blocksize(struct file *file, int size)
 {
 	struct inode *inode = file->f_mapping->host;
diff --git a/block/fops.c b/block/fops.c
index c55cd2ce4733..2a08caa563e8 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -585,6 +585,29 @@ const struct address_space_operations def_blk_aops = {
 };
 #endif /* CONFIG_BUFFER_HEAD */
 
+static loff_t blkdev_seek_hole_data(struct file *file, loff_t offset,
+				    int whence)
+{
+	struct block_device *bdev = I_BDEV(file->f_mapping->host);
+	int error;
+
+	if (!bdev->bd_disk->fops->seek_hole_data)
+		return -EOPNOTSUPP;
+	if (offset < 0 || offset >= bdev_nr_bytes(bdev))
+		return -ENXIO;
+
+	/* the driver does not see dirty page cache: write it back first */
+	error = filemap_fdatawrite_range(file->f_mapping, offset, LLONG_MAX);
+	if (error)
+		return error;
+	filemap_fdatawait_range_keep_errors(file->f_mapping, offset, LLONG_MAX);
+
+	offset = bdev_seek_hole_data(bdev, offset, whence);
+	if (offset < 0)
+		return offset;
+	return vfs_setpos(file, offset, MAX_LFS_FILESIZE);
+}
+
 /*
  * for a block special file file_inode(file)->i_size is zero
  * so we compute the size by hand (just as in block_read/write above)
@@ -593,6 +616,9 @@ static loff_t blkdev_llseek(struct file *file, loff_t offset, int whence)
 {
 	struct inode *bd_inode = bdev_file_inode(file);
 
+	if (whence == SEEK_DATA || whence == SEEK_HOLE)
+		return blkdev_seek_hole_data(file, offset, whence);
+
 	return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
 }
 
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 888da05da931..747ce61f013a 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1668,6 +1668,8 @@ struct block_device_operations {
 			enum blk_unique_id id_type);
 	int (*init_dma_buf_io_ctx)(struct block_device *,
 				   struct dma_buf_io_ctx *);
+	/* contract: see bdev_seek_hole_data() */
+	loff_t (*seek_hole_data)(struct gendisk *disk, loff_t pos, int whence);
 	struct module *owner;
 	const struct pr_ops *pr_ops;
 	const struct blk_se_ops	*se_ops;
@@ -1720,6 +1722,7 @@ static inline void bio_end_io_acct(struct bio *bio, unsigned long start_time)
 }
 
 int bdev_validate_blocksize(struct block_device *bdev, int block_size);
+loff_t bdev_seek_hole_data(struct block_device *bdev, loff_t pos, int whence);
 int set_blocksize(struct file *file, int size);
 
 int lookup_bdev(const char *pathname, dev_t *dev);
-- 
2.53.0

