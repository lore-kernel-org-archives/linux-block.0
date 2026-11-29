Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975316;
	b=hnn3WOR0q9oRd5aac2/QjWOHCxEawgU7ypvGZp2wVrSMoTQ2BxK32uSSqZ5TMiIFbvj+
	 zUDEek2rikGwUTy1ZNOHteqGZbM9m7ymp+PAwkTeXY0pQhM/DrYSh1H4RUFJ2pn+j+yRv
	 ZUpBOs8TvoX/WIfMQeb7MJli4VyR78/e6XEkFWiCt+SgIxtSnKQsim77uTALd6zikTXvW
	 M3WNWyl5uul+/ojfph5MPFHaCwpJrVvHrtC9SdG+DQ8crchhmAtWVFiAaZOZw3ZFp74VU
	 OJhto9R2H7Tra4/4IG7b8Xtc7cvR0QI2YWyZW1UoJz2X8iBjmS8UF299rhBuWeCqkLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975316;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=7FMBVRWr1JcluJooK/aCBEvndPXHPSlhQTiBgr+RMfc=;
	b=SqfGXSQBjtlH9Nxalggq10GZaUelMjqsQSfEJtElFSvK3fwfvuQZCzOnmZ4yRJ8R//jq
	 OLAEu4RFzF8zgPTpTbWso9h6KpCoSRMAbRR4ALXAyyCa2ZZfoF5Sqzm9AukeE96v12fOL
	 B7vxuYhdOLORTfZiou3NFs0ufJQHSDQlZ6+FlU9LWs4FWVcAAd7TaXO/cmx8LBl/tzwf3
	 IutZSTznG769KtUo0WnlfSrf7xZChqOg3YDGiONsycne/CFBceahbHkikxCUHDKW95luI
	 HWvnnZZjd5epABngzaoPNLS7YRQTgLRDz4c2mSl66mNitexgjWijGpxZ4iCS5vA1fvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwrC+gnD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F0D606A33A;
	Sun, 29 Nov 2026 18:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UwrC+gnD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795975316;
	b=UoNfoRoa9Jz6yvs4CTL/f9YWKpOL41tQ6+koWjunp+VtyOuF4VVaKIYWBWh0d5yjMyA6
	 3utatAKofYxwVWmWRdUk/1XQVmNp43OaH8KqfefarxD5Jdy5RxBPPXxcodHbscfKzAMg4
	 91PgfDb5rM68fW/ioohWx48rosC2PSys1lKoEuOHaI3l7SY6Rw0kJXelmZ4iislNE1Bua
	 7i9+IbUN072lp4sCNSpzScSqGRvEF1bm7yVMXkKVz/+aur9GEaIrdxodt/FGDQ7LwtlYS
	 UNMJ9+rWaD0XeQeG4P46smmkaIwP4TvEvfbZ03JBwb+TWfmqVkFUhCDgPtE2A9lNiTw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795975316;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=7FMBVRWr1JcluJooK/aCBEvndPXHPSlhQTiBgr+RMfc=;
	b=XFZMsgLpi9uLZucAsVRq9QrPc9KiCI/YakKsv1XpCHaH2rHaUi0FkBes7FugpH8yQPXl
	 eGlx7j81pfuJQR5uRbAyYUZ2TIJwoiDwT3JgVkWgkBt+mnEJhwEUpX7+/U7XlWQH6Jq+V
	 TO6psmEZ9ZQJnBi3ElVHhjk0x4yUTZh01tFOdGG5IYhJ+VGLIEMFz893cQf7+gQcIXcUU
	 63KE6AourfVACEcYu/SHdZ35rrdfoCziQ5WzTE3vbj8IgEBlYJbDF/OTqtz7urWx+mVV7
	 TzMR1L5VJTtLbe/wovwtvKsRAsBfzHd3F6pfp209nffmJLQkOKmaPllSw6l4TIypNvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 806DF1F00896;
	Sun, 29 Nov 2026 18:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795975315;
	bh=7FMBVRWr1JcluJooK/aCBEvndPXHPSlhQTiBgr+RMfc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=UwrC+gnDXqzKPIoHz32k95/bKrh2zs54FnvZ4dpif6Y7tYmm2fbohWjcq4J9RID6F
	 pjFuHEImS0wgW0LPClLC5+xJgUD92l4KRfzgE0kgsAU75ftR3/6i7aLTY/GDDaEVbJ
	 vcQnTZcZ0QLDrsaPB8Zn5fy0zwoWG1MZtaiwIc/IJLzaM52s9g/RNWD/xKVRHMoApX
	 pUdE6wja54gf0oXczuuFgGBTDbQOs63qnaNndiSzFlH5MTOdPV5MSzIO2e74SHDD7X
	 uUekZ2ZaUvN+bJFNs2LFczP4vq9wMIttwQAFqBfau2XvzIvTDfNJ9eUdZW5o43uABQ
	 9l0w291qwevmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 049EF4E541;
	Sun, 29 Nov 2026 18:01:55 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.1.y 0/3] zram: wait for backing reads before partial I/O
 uses the page
Date: Sun, 29 Nov 2026 17:58:39 +0000
Message-Id: <20261129-zram-sync-61c-v1-0-01e080d45ad1@certik.com>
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
X-B4-Tracking: v=1; b=H4sIAM9nDGsC/1WNSw7CMAxEr1J5jUsdqkhwFcQiH5cGQYLigihV7
 04CK5bzNPNmAeEcWODQLJD5GSSkWAJtGnCjiWfG4EsG1SlNpPb4zuaGMkeHmhyqbmBvup7croe
 yuWcewuvrO4JuqZ3h9MPysBd2U3XVojXCaLOJbqxIOPoppStWvv37gHX9ALh4QyOmAAAA
X-Change-ID: 20261129-zram-sync-61c-20feda041c34
To: stable@vger.kernel.org
Cc: hch@lst.de, akpm@linux-foundation.org, senozhatsky@chromium.org, 
 minchan@kernel.org, ngupta@vflare.org, linux-block@vger.kernel.org, 
 axboe@kernel.dk, shenxiaogll@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795975119; l=2081;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=A+9i1hX0s9Fs7qaRsUF0gZiZ5S6b2s8PRPHRPjuAkFo=;
 b=hnIxPFG6NJguvTF7tfRCYgZAVmcYRIiCM2inp4MFr1MuH/TaVZNb4ERHxzWImFtI9B9ltHyIe
 BppRUN8QtC9AVElp7hI9sDLMcgBDflwvZdExMFUwSxft9wzDqtVeGYX
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

This replaces a 6.1 backport of commit 732fd9f0b9c1 ("zram: fix
use-after-free in zram_bvec_write_partial()"), which failed to apply
in <2026061535-fraying-pronto-cba0@gregkh>.

On 6.1 a partial read or write of a written-back slot goes through
read_from_bdev_sync(), but its worker only submits the read and
returns. The caller then copies from or frees the temporary page while
the read is still in flight. Upstream fixed that worker in commit
4e3c87b9421d ("zram: fix synchronous reads") and commit 1e9460d132cc
("zram: return errors from read_from_bdev_sync"), which never came to
6.1. This series backports those two plus commit 1b1a4e4d6797 ("zram:
read slot block idx under slot lock").

The one-line upstream fix itself isn't included. It passes a NULL
parent to pick the sync path, but 6.1 picks it by partial_io, and a NULL
parent on a written-back slot returns -EOPNOTSUPP there. After patches
1 and 2 the partial path already waits and returns the read status.

Tested on v6.1.193:
- arm64 with 64K pages (the only config that uses the sync worker),
  W=1 build of drivers/block/zram/zram_drv.o, base vs patched with the
  same config, no new warnings.
- In a QEMU guest, a slot was written back to a backing device, then
  read and written with partial I/O. Both data checks failed on the
  base kernel and passed with the series.
- A full-page writeback smoke boot passed on both kernels.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Christoph Hellwig (2):
      zram: fix synchronous reads
      zram: return errors from read_from_bdev_sync

Sergey Senozhatsky (1):
      zram: read slot block idx under slot lock

 drivers/block/zram/zram_drv.c | 39 ++++++++++++++++++---------------------
 1 file changed, 18 insertions(+), 21 deletions(-)
---
base-commit: 1ca1436ccc68275d0b43b6a730b3940fcc46b7c2
change-id: 20261129-zram-sync-61c-20feda041c34

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


