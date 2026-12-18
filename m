Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606989;
	b=gzW/Ylae1TOoFCgTbO7AIyXJS/dHkgLbHo/V2a9DBlmiTCNJU/2CNkBhirii/5Tjb6Ax
	 rLDhLNBhc8baAz14mD9SbOSjhkTJ9UTyVhN2RTmmfryMbxUhPztS6l6Quq8Gj9PW3PDiu
	 S4+6pBhzDA2UlMR4529RDBLSCgYvGD6JZ8A78Z4zLlRjoI1J9ZoJgRYfMRgjy9ij3JUh5
	 /HIPG2/Ae1UIbPtA0wnVFe6E+CmeLrJ0pmT/cPqiKFYHg99zHF6/38OpAqbpnHv55alJt
	 ngcEG8pAovyIqizQg3xbAcoDNhMlSwo8AcQs5QZsMMZ2N1N3gx7oC3jm/+OxZokvxRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
	b=zyAl6HelGugi1ufWIOU9zovOAT9pF5RZi99mZ0G/tWQnclf51UASm0pDbzRP5+R/OMX0
	 6ckN76nVrBD2z9pdLz35hmEoDn8hSCMyx+lNI+TMJAdVa6xDSHPah+WWL1TEJqjdhPkE9
	 YzTpDL/v8F+E6VW4ttS/U7Alsc55dc0zJ6oPiQuHlPSpX5Ij2wGYwPCv+ssbsSs2GD8/Q
	 rwsD7426g4DJTJuz40EUEI9RvLzP88nVHZCMyiyiWD2eHLVDF03qcUMpItDp15NZ6VOLy
	 gSMaHayK/0rN/ZncaYlbrDwfLT3BKEdsdCqOnlI/iED61oQ2FpierqSgsbQAylWwkVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O13b8Hm/";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B286606A680
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:16:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B286606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O13b8Hm/
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-8479f46ecd8so858972a34.0
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606981; x=1798211781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
        b=O13b8Hm/zv3JN9EbwtfMUlUSG9lOCNvlhyU5wqFSoeG4Wo7q2JWsOnCs2ajZiv/rqI
         P/bleOCFSxOPxy1I8Ah1/4KNN5ET7suMPG83pFRBMEQxrHzws6B7M5oTeYa8rSIju4UA
         3PLdBjRcwyToErMnBeCQqxN5W/9vsSAEEmL6AeSkZ/NdqcP3DBxtg+vMFtvL2Wcs+g8Z
         B44oNOXXwqrLxxXILm7fmXl3RE40BzLCjiYlmuYMZU5S630l65kXLrdqptVJcJsA3x1D
         /TxaeOxQSrz66AKOMtn7xvAsm4rSV3mcw6p6rDtrwxZa9ZJPGWhxTFLugxl2QFJHBLHz
         kYVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606981; x=1798211781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
        b=S1OD1LngFSxOuDSP/mO11VC6MX0jU/0apuk3Ck7RoD8r/O/x7mR8ALdkmwD00mRMdw
         eiJvsXoH34hllf9sIpckJmxS6RGeYQ+cF0ViRXkOoRXFRt0oyrTZrbw1A77mbfKNUd44
         WoXH++0Nl7a6zkwHfCaYloGcpBkU1sHrYlih5AyVLBuU/BZUxnhls4J72sWxcbiDPr7A
         JzHSt942/vN+VkCAKYrdTQN+ZjZH+MshM/gdVlIX8O/77HaRomPlcbBpHzjBLnIxziqf
         tVk1l1LrTKOSUjLBlIoSEJI8wn6ZBWGJ39yOYx8gkWGVVlhf7viddSYBS8OVOiQ8kFoA
         a0tg==
X-Forwarded-Encrypted: i=1; AL+hErGNVyLwlkhbkpQTTREiBE9uFZ9zQhzXJhGVq20hmgdMGzZe6YI4Nx2lglUqXkfFQxq8BcKv+lplSmFQ7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEK5xRZXb/OJRWbdRYwykjA+PFKI2HaPMXdoF1nFIOvO0g9dIWb
	ovZUUJ+5RXHS6L5CcAKfK2WSai6qkJOhNGujnFucG0+uOU4U8mpUfMjl
X-Gm-Gg: AZFdTZdmZg6S1hfjOYwnyajo2URDBKFni3G2+2RiUKyRWBowxnxTc0hvr1N1jMIAajr
	WlYQGpnl678ux6xkKTA6b9uaEGe8bGHS/fl4uAVgVtlu/LJtsvXtdsuYt9SxubPnHfY9jDfDMAI
	zVF+U/mB5boVT7AhH65GI8sV8/o4EkKbBt+T/Ctn0iu6wFTNMKDCov7CeNxi3cH/aNjneNmXf+M
	LoQ0Qj13WodTsPE3ztBTe5+FFIoqVmzpv29D59WaJyvbzI7jcygrNI1W7fnakrLF/c0faqxpyjA
	btEzu+jPVI+DyrrrYakiLvnsIiPJtoYyqd8T/xn28CSuHVlaXGKYteBBQoufjsGmcxNUgRDVtrl
	VbTZaebYj3OMuV5RM113NFie+fxtNoY/SPVHqh49dAwY9+ya5DfbTXKW0lYoixYX7iLXTxU61M7
	2FXwLUm52C2Uf2H8ZpId44Inkv+Oj1kiAKb0oydvVKWE1AtT3VCYJSIv0schEM9w04gnSK1MRq8
	0UetGfFDLjeIV/HfdUYeQJEPbFzuxlIKdvbjeVAwuL8RytRIch2pyqImPlS9hU/xyoGFXGevbW0
	Y7AQlwCORgp6OAz31uZv0nVCSMme7hi8oaAIz/kpf/sVQbjVRwa2rM439jkRjJm8nyyfBcEHpBV
	jui3dCySmG8NHYm8GHjV/AmYTG+WDlM8UBzvFfzQciUt8g+CSzNNxrWJbNSFf+skGStznhdFFiW
	NBHyX679hth7xmZ+nPfKJIlp0DlEPL7xr9vFYwxekdrX9d18CQBT/Em5NlXdr1zQ==
X-Received: by 2002:a05:6830:b14:b0:863:6bf9:dde8 with SMTP id 46e09a7af769-86630498be4mr3882670a34.21.1797606981123;
        Fri, 18 Dec 2026 07:16:21 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:20 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/7] ublk: pin ublk char device over the quiesce cancel
Date: Fri, 18 Dec 2026 16:24:32 +0100
Message-ID: <7df73023fbc3e86d76956cbc45a2e1db19f83de6.1797605771.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797605771.git.tom.leiming@gmail.com>
References: <cover.1797605771.git.tom.leiming@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

UBLK_U_CMD_QUIESCE_DEV cancels the io commands after dropping
ub->mutex, and nothing ties the cancel to the ublk server it is meant
for:

- on a device which isn't live, it returns 0 and still cancels. During
  user recovery that takes the FETCH commands of the new ublk server
  without setting ->canceling, so END_USER_RECOVERY goes on, and the
  next request for such a tag dereferences the NULL io->cmd in
  ublk_queue_cmd().

- after the unlock, ublk server may exit and a new one may attach
  before the cancel runs, with the same result.

Do as ublk_stop_dev() does: hold a reference of ublk char device,
taken under ub->mutex, over the cancel. Its release can't run, so no
new ublk server can attach. Cancel nothing if the device isn't open:
each command holds a reference of the file, so none is left.

Fixes: b465ae7b2524 ("ublk: add feature UBLK_F_QUIESCE")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 61a5b69d1910..f974b23d05a6 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5488,6 +5488,7 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 {
 	/* zero means wait forever */
 	u64 timeout_ms = header->data[0];
+	struct file *file = NULL;
 	struct gendisk *disk;
 	int ret = -ENODEV;
 
@@ -5516,15 +5517,23 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	if (!timeout_ms)
 		timeout_ms = UINT_MAX;
 	ret = ublk_wait_for_idle_io(ub, timeout_ms);
+	/* no release, so no new ublk server, until the cancel is done */
+	if (!ret)
+		file = ublk_get_ch_file(ub);
 
 put_disk:
 	ublk_put_disk(disk);
 unlock:
 	mutex_unlock(&ub->mutex);
 
-	/* Cancel pending uring_cmd */
-	if (!ret)
+	/*
+	 * Cancel pending uring_cmd, without ub->mutex: see ublk_stop_dev().
+	 * No ublk char device means no server, and nothing to cancel.
+	 */
+	if (file) {
 		ublk_cancel_dev(ub);
+		fput(file);
+	}
 	return ret;
 }
 
-- 
2.56.1

