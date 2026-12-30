Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638344;
	b=DrbKz6ebKs0zWp0MnNrwQTpS8IPvNWCGiXrJMoDxVg5q65H55BFcJs0WeKdnmwIXDj45
	 b5zcPj6GU7Tvzjn5k4Vcq+mDxSVdgQIi2IiwOQKqB3smWwFZux9bA7vv37F85PWQJO3X0
	 cQMmha6ah/6eWE0X1WXorWlNVGgpwI1CthOl00hwF9qwtaESoZVwtae16yQLOrIfkZQqn
	 WN631QAaMCPkdjLNjcKtjR2VT8cCd7F3BBnJp9JoOXxnH1e3fa9Hg2e/zcy6grRg7D6YN
	 qDWP1p22u42zPlz0cTSeePxUw03YPCp5UQMGEs5adma50qMbspAQH2huxaHZCKh6Dvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638344;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:DKIM-Signature;
	bh=1i1IqafejRnTmSQXBFQg2TDV9YNFVk3vQ1MKq9la8GU=;
	b=Ec9PARQFZQ0ke/ZQ5qTh602kMVvmzf/FS9EsfhaPfq96UsHPLDoXHMTgxN0xjiPzc85V
	 ivjBuyZViC+bw/oh6FbbdAGfE8m9zNk7Cr4g5mXgjSIBUy+f3ZFOhhfy9R9A+A4fwscmZ
	 mKL+Fry3++8F2xxnnY3kXSHiaVIrUFfZb1diKmwTrc8ROf2J77nKTzJZhwuy1QIcHllz2
	 Uyt2wc9h2zWez/44wEF3BlsNIWG1y6kc0MjBidaOToIG+Fnea+JUbDMrZEBmKU+6AO2nw
	 ODQatmSObju36Rb4m0+BnbOg4ancYr47+bYebewHw6NmR4AL8BS61u6mcMbTa+w4EUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=iLfo0B4N;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C0F606A31F;
	Wed, 30 Dec 2026 13:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=iLfo0B4N
Received: from abreu (ip-095-090-245-133.vkd79.pools.vodafone-ip.de [95.90.245.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 8726B4C621167B;
	Wed, 30 Dec 2026 14:44:34 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: David Howells <dhowells@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Mike Marshall <hubcap@omnibond.com>,
	Martin Brandenburg <martin@omnibond.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	devel@lists.orangefs.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] iov_iter: Build ITER_XARRAY support only when it is used
Date: Wed, 30 Dec 2026 14:44:21 +0100
Message-ID: <20261230134426.546915-2-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261230134426.546915-1-pmenzel@molgen.mpg.de>
References: <20261230134426.546915-1-pmenzel@molgen.mpg.de>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798638275; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=1i1IqafejRnTmSQXBFQg2TDV9YNFVk3vQ1MKq9la8GU=; 
	b=iLfo0B4NRI/z1jJQ8PwImkeD5wDWGi+PL4lqpX9cCk4QE85VbKKH//igDkRyj++MysnxRITVJv2S
	Ldp8JnMxtXZmS2UooZ7X3sN58y6di9PrRLpLd0ismn4+k/uRGX4vpHYdtnGF7VVdyj13d/Z7Xn+dbW
	4j3HiDPP0ib8OOhSLtMEUVveSl4N7e1g+8+uGcX5LvNluW+xF4gnl0bZIzTcrBFg56sgdZXwIedKxJ
	9w+wsGRSN3moIExtgbTTj0/HctR92SUHFQlAFNkDJVnKfHcBVE0kenD2ymvB5mDAX7BZNgNHmTGv4v
	qS3dm8/uoYmFQJXLvuw9i4W543h4T/TQ==

Like ITER_BVECQ, the iterator type ITER_XARRAY has only few users: the
network filesystem library, OrangeFS and a KUnit test. All of them are
optional, but every kernel carries the code to walk such iterators,
which hurts in size-constrained environments, like flash ROM chips.

Add the hidden option ITER_XARRAY, and select it from NETFS_SUPPORT,
ORANGEFS_FS and TEST_IOV_ITER. Without it, iov_iter_is_xarray() is
always false, so the compiler drops the branches, and iov_iter_xarray()
isn’t available.

The other iterator types stay unconditional. ITER_UBUF, ITER_IOVEC,
ITER_KVEC and ITER_BVEC are used by core code, for example, in
fs/read_write.c and fs/splice.c, and ITER_DMABUF_MAP costs only
64 bytes.

With GCC 12.5.0, this shrinks the text of tinyconfig by another
3520 bytes on i386 and 3808 bytes on x86_64.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Claude Code (claude-opus-5-6) wrote the patch and the commit message.
    
    i386 and x86_64 tinyconfig and defconfig build without warnings, also
    without any network filesystem, and with OrangeFS as the only user.
    These x86_64 defconfig kernels, except the OrangeFS one, and an i386
    kernel with a serial console and an initramfs boot in QEMU. The iov_iter
    and bvecq KUnit tests, including the four for ITER_XARRAY, pass in QEMU.
    Network filesystems and OrangeFS were only built, not run.

 fs/netfs/Kconfig    | 1 +
 fs/orangefs/Kconfig | 1 +
 include/linux/uio.h | 2 +-
 lib/Kconfig         | 6 ++++++
 lib/Kconfig.debug   | 1 +
 lib/iov_iter.c      | 2 ++
 lib/scatterlist.c   | 4 ++++
 7 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/fs/netfs/Kconfig b/fs/netfs/Kconfig
index 69748074cded5..03a54036efdce 100644
--- a/fs/netfs/Kconfig
+++ b/fs/netfs/Kconfig
@@ -3,6 +3,7 @@
 config NETFS_SUPPORT
 	tristate
 	select ITER_BVECQ
+	select ITER_XARRAY
 	help
 	  This option enables support for network filesystems, including
 	  helpers for high-level buffered I/O, abstracting out read
diff --git a/fs/orangefs/Kconfig b/fs/orangefs/Kconfig
index 890c0ae9a4530..88a9723b0f2c4 100644
--- a/fs/orangefs/Kconfig
+++ b/fs/orangefs/Kconfig
@@ -2,6 +2,7 @@
 config ORANGEFS_FS
 	tristate "ORANGEFS (Powered by PVFS) support"
 	select FS_POSIX_ACL
+	select ITER_XARRAY
 	help
 	   Orange is a parallel file system designed for use on high end
 	   computing (HEC) systems.
diff --git a/include/linux/uio.h b/include/linux/uio.h
index 1a738db45e083..ccdb76b4da918 100644
--- a/include/linux/uio.h
+++ b/include/linux/uio.h
@@ -154,7 +154,7 @@ static inline bool iov_iter_is_bvecq(const struct iov_iter *i)
 
 static inline bool iov_iter_is_xarray(const struct iov_iter *i)
 {
-	return iov_iter_type(i) == ITER_XARRAY;
+	return IS_ENABLED(CONFIG_ITER_XARRAY) && iov_iter_type(i) == ITER_XARRAY;
 }
 
 static inline bool iov_iter_is_dmabuf_map(const struct iov_iter *i)
diff --git a/lib/Kconfig b/lib/Kconfig
index d9ad0826d9fdb..89d4499d53945 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -490,6 +490,12 @@ config ITER_BVECQ
 	  Support for I/O iterators over a segmented queue of bio_vec[] arrays
 	  (struct bvecq).  Selected by the users of iov_iter_bvec_queue().
 
+config ITER_XARRAY
+	bool
+	help
+	  Support for I/O iterators over the pages in an xarray.  Selected by
+	  the users of iov_iter_xarray().
+
 config SG_SPLIT
 	def_bool n
 	help
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index a5a39453217d2..853f9675faf1b 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2369,6 +2369,7 @@ config TEST_IOV_ITER
 	depends on KUNIT
 	depends on MMU
 	select ITER_BVECQ
+	select ITER_XARRAY
 	default KUNIT_ALL_TESTS
 	help
 	  Enable this to turn on testing of the operation of the I/O iterator
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index 172902b276a8d..244022215c1b3 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -767,6 +767,7 @@ void iov_iter_bvec_queue(struct iov_iter *i, unsigned int direction,
 EXPORT_SYMBOL(iov_iter_bvec_queue);
 #endif /* CONFIG_ITER_BVECQ */
 
+#ifdef CONFIG_ITER_XARRAY
 /**
  * iov_iter_xarray - Initialise an I/O iterator to use the pages in an xarray
  * @i: The iterator to initialise.
@@ -794,6 +795,7 @@ void iov_iter_xarray(struct iov_iter *i, unsigned int direction,
 	};
 }
 EXPORT_SYMBOL(iov_iter_xarray);
+#endif /* CONFIG_ITER_XARRAY */
 
 void iov_iter_dmabuf_map(struct iov_iter *i, unsigned int direction,
 			 struct dma_buf_io_map *map,
diff --git a/lib/scatterlist.c b/lib/scatterlist.c
index bc96c89f68735..c30f52c6048e9 100644
--- a/lib/scatterlist.c
+++ b/lib/scatterlist.c
@@ -1332,6 +1332,7 @@ static ssize_t extract_bvecq_to_sg(struct iov_iter *iter,
 }
 #endif /* CONFIG_ITER_BVECQ */
 
+#ifdef CONFIG_ITER_XARRAY
 /*
  * Extract up to sg_max folios from an XARRAY-type iterator and add them to
  * the scatterlist.  The pages are not pinned.
@@ -1381,6 +1382,7 @@ static ssize_t extract_xarray_to_sg(struct iov_iter *iter,
 		iov_iter_advance(iter, ret);
 	return ret;
 }
+#endif /* CONFIG_ITER_XARRAY */
 
 /**
  * extract_iter_to_sg - Extract pages from an iterator and add to an sglist
@@ -1433,9 +1435,11 @@ ssize_t extract_iter_to_sg(struct iov_iter *iter, size_t maxsize,
 		return extract_bvecq_to_sg(iter, maxsize, sgtable, sg_max,
 					   extraction_flags);
 #endif
+#ifdef CONFIG_ITER_XARRAY
 	case ITER_XARRAY:
 		return extract_xarray_to_sg(iter, maxsize, sgtable, sg_max,
 					    extraction_flags);
+#endif
 	default:
 		pr_err("%s(%u) unsupported\n", __func__, iov_iter_type(iter));
 		WARN_ON_ONCE(1);
-- 
2.56.1

