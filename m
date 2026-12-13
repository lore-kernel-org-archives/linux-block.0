Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170976;
	b=IOpz1xwa1t7VH2oWlrkum9HWNXaP5DQWsfnLNM3XdYuWTEokMcL8f/vKsZfqlAqv7aGf
	 mdfo9Vwq/AxaosdYSdUAKAGLeqOtI+KOprJGMQrMBrIoBhyA6mZsa8XyZjPY1coIfyOoy
	 QtJUFG/3g8WVI5Lo6hHXvOkb9SQKiLUqdSEDHIK+RuNp6O1elWx3d8/u15ZGR7MS5PaYp
	 6lYKZH7JRKyts+j/iJ8TSCk9M7ylX5ZwunJCZHCmknN6+sTSPLKrVu5XlpuAPsYZJZiqd
	 19xIBEQuTFm7OGB48OX5N/Ej1lEa5pQIw/Nee8Q8SdKbK8cvyE+v2AJtK0+oAXnGNVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
	b=AqP3n2R93GOlsjZEokNl2i2iK+COmorp5tlRqEhu3vF0nqHsp4NIyeosRCyipi+ZpKdf
	 QIvOUC8O/rHsu03eDKXs3LNB8J4BLrP77dmNqp7lKtlB8X03YyyZLNKCNT9oR888P5R1E
	 bwL12TnyGtrpl0af31BzXtYrqGyeSm1iiYg0ycaBY90bEeqo84cRXXXyVMHekuRdtwkNn
	 x6Q7Wo9//WiFq0Bb28I3GNCTejErCkISzKoCMMiNZYwjGSsjZCPU4IH1ODyHNN6h1GTzD
	 9ijuU6JF6+qMNT0j04GljxqEqJzqH1Q+pHZlB815Zix5VxAri3b7zmqywDt+citMKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoubqDHx;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD8B606A32D
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 14:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD8B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoubqDHx
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94960131b30so240834485a.0
        for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 06:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170975; x=1797775775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
        b=ZoubqDHxQsVw/OWs/SrzjJnJx/478EZhrRO0zovcq6UEjoMqJJL16th5O+BHky3H6c
         rJFBUCv607z/Vt70Z2bZy/X6EQLpHXMEY8fvlevsWFPE026x+2Ae5xqFoXiGCdZaROBV
         a1wWmHhuCxo8qlFsG0RzUrZbkWNa360tPYVllATVbQ6uqhMlPTzD6FBHO2MQMbVDS8On
         sMxasHNi89vQ4617MKLiv9HA2XtrorzxCan3t5/YBfhJq9I1qUzlaedkUmRC/dQxR6mh
         X5HX3KqHyMY8bJy2zVcC7ULeOvMbL5zVhG5xywInUQdHFGO8xGctC8ppcryyY6dHX1N8
         TQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170975; x=1797775775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
        b=SZt8G6L5hFw78hshhicDmTY5Uy7sO3ytCNdj9VCSqw3+jR+gX62IAWK9FBRnJSZ8NA
         NfVCpWug/nbI6CNB28Vl/EfnqlAHNYlouIKg+f26QTAJkIjJbY8SZU1yA8x6zdyCGFOT
         c7TIbq4em2ZvqbRxoUpUSM075SG0O2utKq4uspH1BYU7FTHRBpYGwqS0nFj1adPd4fQn
         CdtL1638CnocB62+EeBJgaBSQdiyGTT8to9xtx8NCBuX+UthXAxmzvf3LTC+PwFD7ktu
         lA87/T0uHjfwxxV8eOUaBbDAAzf+8Zrki50W3D3vdMSg/i2cqJukygslRvX+ha+/LdIB
         ifWQ==
X-Forwarded-Encrypted: i=1; AL+hErE5/xTH+uUt0KFRg7PGDrbHChyyD2KkrarcZADa1Lpa29d0T8A/fh+MdtCzsl0XEdWNKlg65L1ieMb9bg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8NtBpUKJjFqzcvc93e8KA/zSdStw20sbqa657QIBYE2Q58XdVk
	pD9+iiU1JryAGk1w50VzQDDv0NwsP1NxiXXL6aVJNGyYD+ju6D/8vZIV
X-Gm-Gg: AZFdTZeKVrn/H22v0XVEBo5Phc0vxVPfbO57fTQ+DNOZm2HF5ibB0+dxifpQxazK69D
	kdzVnwi+YAc1Nz+IfNoo5I6NzQA5QXbRIaRB8wQFOAB7RwuuJO9TtL45d9tSELY3k/SvLivnnLD
	N1IPyNushYJYIWnqoriGHTMnO1QzKEs4yBUmxh7JhGdp04sii0eY7QKwp5fVG41pOVzMJZnhmYM
	Gr6BoVQo2LpXwom8Rnx+KTw7BeaOxpq/4Tqyna/AcWb8Cuu4yN9Z8alKR672DKhhnJIjv3wgiq2
	WaEEw6LVnmWLytMDTFPEITJ5GsBoWecUsfWMNM9Qeet+59NEVY29rw/jHIzGE1hZHuKXp5+Do0Q
	NjxjnPJ2itmaB02wCyw4tZclWkx22mpxjDigHPi5hvSk6fGNzfhAVIYyQHJWtch7zy4DlNo7idu
	WrkJhoXFrW2ZbkoP9nxWMJqh7GPjBnwwAcRGx1S0e4hTm1UNtefpWh18XQuIgkcX5CufiH97/HH
	qFih1igHTsVz+SVKH5iEm5ktZ+glrKiBPBcX8i4WThSNdlrBEREqwRW4DYATuyjlpQV7IKKTuiR
	Q2IpPBjLHhSXjFv+ZzlVRVM6pMBt7uw/c3M=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr710568485a.34.1797170975281;
        Sun, 13 Dec 2026 06:09:35 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2720b45asm161904785a.11.2026.12.13.06.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:09:35 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 09:05:38 -0500
Message-ID: <20261213140538.d235cdb9ec748da8@gmail.com>
In-Reply-To: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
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

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
pages match a registered shmem buffer still returns
UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
buffer index and offset in iod->addr with the server's buffer address,
while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
The server decodes a bogus buffer index: kublk fails the write with
-EINVAL when the index is invalid, or if the bogus index hits a
registered buffer, the server silently writes wrong data from that
buffer.

Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
Documentation/block/ublk.rst.

Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
Cc: stable@vger.kernel.org
Suggested-by: Ming Lei <tom.leiming@gmail.com>
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
instead of skipping it in ublk_dispatch_req(), note silent wrong-data
corruption when a bogus index hits a registered buffer, and document in
Documentation/block/ublk.rst.

 Documentation/block/ublk.rst | 4 ++++
 drivers/block/ublk_drv.c     | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index f07611b0d4..b182835fc9 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -599,6 +599,10 @@ Limitations
 - **Contiguous data only**: each I/O request's data must be contiguous
   within a single registered buffer. Scatter/gather I/O that spans
   multiple non-adjacent registered buffers cannot use the zero-copy path.
+- **No NEED_GET_DATA**: ``UBLK_F_NEED_GET_DATA`` is not supported with
+  ``UBLK_F_SHMEM_ZC`` and is cleared by ``UBLK_U_CMD_ADD_DEV``. Fallback
+  writes use the buffer passed by ``UBLK_U_IO_FETCH_REQ`` or
+  ``UBLK_U_IO_COMMIT_AND_FETCH_REQ``.
 
 Control Commands
 ~~~~~~~~~~~~~~~~
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 3ab4a5e91b..5e0ed5afb5 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5030,7 +5030,7 @@ static int ublk_ctrl_add_dev(const struct ublksrv_ctrl_cmd *header)
 
 	/* GET_DATA isn't needed any more with USER_COPY or ZERO COPY */
 	if (ub->dev_info.flags & (UBLK_F_USER_COPY | UBLK_F_SUPPORT_ZERO_COPY |
-				UBLK_F_AUTO_BUF_REG))
+				UBLK_F_AUTO_BUF_REG | UBLK_F_SHMEM_ZC))
 		ub->dev_info.flags &= ~UBLK_F_NEED_GET_DATA;
 
 	/* UBLK_F_BATCH_IO doesn't support GET_DATA */
-- 
2.53.0
