Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638305;
	b=XRMC8SupgRog3lav6vduSHww0R/jhay8EwPvVHcz1wFetl1pa/tSshvsgttusVtBAe10
	 WZlFuoPd//DhdEMaTTDarc7EOSzxgze4xBlmRm9P2noZiY9tad/rJukj9dE3U+2FpZBcc
	 +QaDzP4LMCBVYbAWQG4KF4vYpPZoJuT8o9nYR2gn4UiV4SR8UfjzzRudoAX6WX8cYYdVb
	 /Evg/esXn8BARun0YyWC67jyv12cF3+2vMTjMyFuenr9r5yS3Jb4gWTQTNg1p5K8XLBVS
	 GKoFUdAn6GQ5pv38tggKlncLj7tqZi0uJPaDmWFGaEh0pZhZilcV3hWhNI/T73Csr5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638305;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=44IqYdQ9c6dN/tEGQH3EOtO38a4GokNlKFBu8CRzXXc=;
	b=duPzhcT3IYYv7Q86XBPhL3gTDhLNUeDrXfHVWP3Irn9/P/JWp2rU0z71OASjxo8n7xL1
	 XnC/cdQNz+BHOzVfX4YtHhciCbjBcqm5+E5rf/L7J85cr5hKK9nDzlFSNbPOoYpKr1CMu
	 W2Nbj0fAkBT4tTlZxHcXGqGpmqa1cozV4raieZat/KJCRhoX8tAOLgJ/dLg15LeASwHjK
	 WEm9l2hyDCb+7wn/4BFjBRcTm7Q1EebQSdHEkAcMR/PphmnEo8dkuojQKEfsOSW7WMo9R
	 uoZdnZ2MZXMX3fzFy8k4GSRAx7MNKY6bBkxVUXLgwNveClMvnuuX3eXMX9HicP376Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b="n/MjIIDC";
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC0E606A31F;
	Wed, 30 Dec 2026 13:45:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DC0E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=n/MjIIDC
Received: from abreu (ip-095-090-245-133.vkd79.pools.vodafone-ip.de [95.90.245.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id E9D404C5E4F55E;
	Wed, 30 Dec 2026 14:44:30 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: David Howells <dhowells@redhat.com>,
	Christian Brauner <brauner@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	Mike Marshall <hubcap@omnibond.com>,
	Martin Brandenburg <martin@omnibond.com>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	devel@lists.orangefs.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] iov_iter: Build ITER_BVECQ support only when it is used
Date: Wed, 30 Dec 2026 14:44:20 +0100
Message-ID: <20261230134426.546915-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
	t=1798638271; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=44IqYdQ9c6dN/tEGQH3EOtO38a4GokNlKFBu8CRzXXc=; 
	b=n/MjIIDCAcqGFJac3seHLLorh0mFJEL46/Kc37ILQKD1e1mVaBwrJg6doIE1CdkCXEiTcKnZtvY+
	/52OUG2Q5Ux4AHEnDBhaVXNCxFmxjSmtMIKSieZxCOuhHsowQiAX1GrdwSDx6RAiZ6kXqcb/ef3DmQ
	JJTATR2+bTy17dwW/vK2ZntD8QUtZdQa3Jm/sd3ughycg4LgTXFaCDOoF25HA5SkXdWOfJcr3EOp+C
	19Y65PiCWdVOv/TqkxVl2RaHCJk9zCd2zqChBbFjc0m5Fuhb6M4/ag5743vMjYdzIg6GnYFVrdjyt2
	rJDA2Iow5Pz51m5vHJYTxb6GCg4nbuEw==

Fitting Linux into size-constrained environments, like flash ROM chips,
where it can be the payload of the firmware, gets harder with each
release, so code without any user should not be built in.

Commit e0261514eb9b ("iov_iter: Add a segmented queue of bio_vec[]")
added the iterator type ITER_BVECQ. Only the network filesystem library,
its users and KUnit tests create such iterators, but every kernel
carries the code to walk them, inlined into each copy function.

Add the hidden option ITER_BVECQ, and select it from NETFS_SUPPORT and
TEST_IOV_ITER. Without it, iov_iter_is_bvecq() is always false, so the
compiler drops the branches, and iov_iter_bvec_queue() isn’t available.

With GCC 12.5.0, this shrinks the text of tinyconfig by 3328 bytes on
i386 and by 3424 bytes on x86_64.

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Claude Code (claude-opus-5-6) found the size increase by comparing v7.3
    and linux-next tinyconfig builds, and wrote the patch and the commit
    message.
    
    i386 and x86_64 tinyconfig and defconfig build without new warnings, and
    an i386 kernel with a serial console and an initramfs boots in QEMU. The
    iov_iter (17) and bvecq (42) KUnit tests pass in QEMU. Network
    filesystems were only built, not run.

 fs/netfs/Kconfig    | 1 +
 include/linux/uio.h | 2 +-
 lib/Kconfig         | 6 ++++++
 lib/Kconfig.debug   | 1 +
 lib/iov_iter.c      | 2 ++
 lib/scatterlist.c   | 4 ++++
 6 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/netfs/Kconfig b/fs/netfs/Kconfig
index d0e7b0971fa3f..69748074cded5 100644
--- a/fs/netfs/Kconfig
+++ b/fs/netfs/Kconfig
@@ -2,6 +2,7 @@
 
 config NETFS_SUPPORT
 	tristate
+	select ITER_BVECQ
 	help
 	  This option enables support for network filesystems, including
 	  helpers for high-level buffered I/O, abstracting out read
diff --git a/include/linux/uio.h b/include/linux/uio.h
index da04bbeebb571..1a738db45e083 100644
--- a/include/linux/uio.h
+++ b/include/linux/uio.h
@@ -149,7 +149,7 @@ static inline bool iov_iter_is_discard(const struct iov_iter *i)
 
 static inline bool iov_iter_is_bvecq(const struct iov_iter *i)
 {
-	return iov_iter_type(i) == ITER_BVECQ;
+	return IS_ENABLED(CONFIG_ITER_BVECQ) && iov_iter_type(i) == ITER_BVECQ;
 }
 
 static inline bool iov_iter_is_xarray(const struct iov_iter *i)
diff --git a/lib/Kconfig b/lib/Kconfig
index e3a1d286a25a0..d9ad0826d9fdb 100644
--- a/lib/Kconfig
+++ b/lib/Kconfig
@@ -484,6 +484,12 @@ source "lib/vdso/Kconfig"
 
 source "lib/fonts/Kconfig"
 
+config ITER_BVECQ
+	bool
+	help
+	  Support for I/O iterators over a segmented queue of bio_vec[] arrays
+	  (struct bvecq).  Selected by the users of iov_iter_bvec_queue().
+
 config SG_SPLIT
 	def_bool n
 	help
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index ad803ac4bd3a2..a5a39453217d2 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2368,6 +2368,7 @@ config TEST_IOV_ITER
 	tristate "Test iov_iter operation" if !KUNIT_ALL_TESTS
 	depends on KUNIT
 	depends on MMU
+	select ITER_BVECQ
 	default KUNIT_ALL_TESTS
 	help
 	  Enable this to turn on testing of the operation of the I/O iterator
diff --git a/lib/iov_iter.c b/lib/iov_iter.c
index 28daa3bbe1826..172902b276a8d 100644
--- a/lib/iov_iter.c
+++ b/lib/iov_iter.c
@@ -735,6 +735,7 @@ void iov_iter_bvec(struct iov_iter *i, unsigned int direction,
 }
 EXPORT_SYMBOL(iov_iter_bvec);
 
+#ifdef CONFIG_ITER_BVECQ
 /**
  * iov_iter_bvec_queue - Initialise an I/O iterator to use a segmented bvec queue
  * @i: The iterator to initialise.
@@ -764,6 +765,7 @@ void iov_iter_bvec_queue(struct iov_iter *i, unsigned int direction,
 	};
 }
 EXPORT_SYMBOL(iov_iter_bvec_queue);
+#endif /* CONFIG_ITER_BVECQ */
 
 /**
  * iov_iter_xarray - Initialise an I/O iterator to use the pages in an xarray
diff --git a/lib/scatterlist.c b/lib/scatterlist.c
index d67f289f93ec3..bc96c89f68735 100644
--- a/lib/scatterlist.c
+++ b/lib/scatterlist.c
@@ -1267,6 +1267,7 @@ static ssize_t extract_kvec_to_sg(struct iov_iter *iter,
 	return ret;
 }
 
+#ifdef CONFIG_ITER_BVECQ
 /*
  * Extract up to sg_max folios from an BVECQ-type iterator and add them to
  * the scatterlist.  The pages are not pinned.
@@ -1329,6 +1330,7 @@ static ssize_t extract_bvecq_to_sg(struct iov_iter *iter,
 	iter->count -= ret;
 	return ret;
 }
+#endif /* CONFIG_ITER_BVECQ */
 
 /*
  * Extract up to sg_max folios from an XARRAY-type iterator and add them to
@@ -1426,9 +1428,11 @@ ssize_t extract_iter_to_sg(struct iov_iter *iter, size_t maxsize,
 	case ITER_KVEC:
 		return extract_kvec_to_sg(iter, maxsize, sgtable, sg_max,
 					  extraction_flags);
+#ifdef CONFIG_ITER_BVECQ
 	case ITER_BVECQ:
 		return extract_bvecq_to_sg(iter, maxsize, sgtable, sg_max,
 					   extraction_flags);
+#endif
 	case ITER_XARRAY:
 		return extract_xarray_to_sg(iter, maxsize, sgtable, sg_max,
 					    extraction_flags);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1

