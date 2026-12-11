Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000419;
	b=KDaLigBLCBNbO/ljKsmQV3wtCXlB8Hn/bg6OO22zsoYqBbS0GtzHCYT/313og7AtfDGw
	 6f+fqYDtXQMRMy0ANhwuYi2NFlGQghvMe52uG+SDf7chP/IqcVAm4z2aGH6r3bGQHC7h1
	 PjIEnQ02SIvI/6bXzR0AH+mMBaWqTsUO6tb4vERelh7mjLycEXNUGmh5N5YLuZG0VCxZR
	 dOiv8qNKhy3z48SKitEZsJIICe8A+AfpnhHPmEcIpdqU5ecwJjlwXVru8S6oi9TE657iw
	 be7J7VmP1GtJlri69Sz1okRyaFS5g6LyvfBKqFuJBts1XS6HdHG4lTHJ+tvU02nAb2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
	b=eeylPqdGMLDdMI7IG4fH+uPLBokRsQXTSi3V9KfBXYBuy+KVIG68k+l12/GNvf7cnGDw
	 wiaToqkc1Kpnm6KXpNwzrjRmFqa9bn1DeaFIsNXypO6rq1heB40p/dPIb2iKDFrv5JDVo
	 63SlqEm8aI8ctQ6gXbKaIhPToPMQfPtSXEpHRfVESqnZyjIG8l+jvZNK4t/g0tX199wS0
	 oZ7JkPfIfR4F+ggvawxwm5xj9SRpZ60MnHBuix/cbp3sT8V1fZUItdoiDw4Sqj3gBA3W6
	 KXhUqfYRjMIPdiK2H0oZnchFZcC5Mh0Lt8j4Tic18vhKUgDrPWbzF4Be560w8Y2QEsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kvSZvXSs;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E612A606A6B4
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 14:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E612A606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kvSZvXSs
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso654252f8f.0
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 06:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000417; x=1797605217; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
        b=kvSZvXSsYgFZhLJbGKMu5Qan/flOLPjmRY+buB7hD2Lsxg9ktqoNXduzZdKro0IshA
         hgyhCCrBxOUhgCMvIQHgRe3Ahj0rUQrZ/J26k+ykIF8n8K9eMTrHu3jA80nzBFiaYzb0
         m/J8iFCbReXIRUpXkH4v0UjeXyKPmjw1VGFBe45sfPr9QFkaGQ+Cva/n4vKJyKbXWv2B
         XgeVw1C2HDrIli+okRX2kxGF8rIQxMu+6SmUrnhVEIEOFveQ4m7Ekrw/pTq08c8SkNfY
         tyJpkK2nL0u2dAYyYojciw+LYmqYa+vG9i3lq1qXwRt2pYRhW2whAUY/g6v6HTgLfLvJ
         h8vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000417; x=1797605217;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
        b=iXG39hZopmq2S96bP8S4s84u4lOw+QTId2BHT+tuKCqcjFHzL6HN9NARxFaQhsq9Y3
         1ZHbZg4WQfM5HJ2xeBFSR0kVeg4xiPZPZ1WbDuiamp9VpRXmQ1rl69gwjqPXNlzaXbiH
         BKhwZDkLpjsvGHGcTm0O3QIk5pEdrVlMQE3NQyDpG2/aoEPXN+9sYPYqxV82cFpNttpO
         IszOAQS2aAQDyO9jj72+oXxN3wtA036EjJatpvGniiztkg36GMVr8HrojrKaJbYlU4xJ
         jd2MslpIy1c1Ut5VFtaAF/umkYVpQbU9PSdmuRFSWh8UBukBwDRwDkVNNkg00BIptL6U
         W1LA==
X-Forwarded-Encrypted: i=1; AL+hErGOaiBOk7zb9BaH6BmbOmsRhWCtrXduj+A1mfpqQH7AziBWM8bYemxfupSYIHtX9eDOy1ZlZh3MoGZoSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6SNjqhHQMHKYbMB3LncAfBK9J6iqJxCohiEfIwjEhkqQSIaPv
	cnd5vmlYegB6u7SA5vyF4C9z9olIhn2H14BIawue5MbQodCQPpMSD6xzFInFiJLb608=
X-Gm-Gg: AZFdTZcFSh577pK3GhYAr/QsU0QEoLrrMkLjCdY9olPe6JhjMGYEbW58mDaRff8N7ce
	lfjYjf19RTuLKLQfCQtrBjCLqh6rzDjepXMxR8HKo7kDcsNX2Ax9zA6RXuOEpDDr7ijlmDOjUX1
	KQ9/5EqnO5bMLhDXIBquOSW01I2aRhq7jutgU5f6NTxzDThA+RFOkiVL5PAWvfCRjzswOoEXR1J
	Qh15Al7Md5/Ml3Zbx2ln8WdTUSBFubVJTLBme1jrfRKnqMONiD/D8nmD4RF8+tvac4KVuzsCq+u
	9LUKtVf8fmvBj5cUc4jiyTUSGshrVTSWA/oIfPxZH4wfYUuLgdVmuQvPdO322UpDIK5uf0Oevhj
	KhB0ssyiUxQw5/QwcAraj6Uk4ARewNJlSB10OUNrI0Hj6wfL3L8ueceonrH1nLW7r/LvDmgDabw
	IMwASsyfZ0DI4FSbhLWfoa9On86FFRPGfGSmbqHqG5Wujw2O9hxvAaRNBG3S0ZauXiVhpfrlpT2
	HnJuFY7DJtkwP3eHLpuEUsHb3JsAyy8aKsblKTuSJt8IC/F1k1xtPc30rJLoys7VJIGtOvebB6B
	NH0/JNCE4UWMQscNY7WkVZXz1ZoJXZqTOjEORV8tmR7FOCKrxmqt8AjhbTqXMi4MxjWUoKZ4aYo
	kfeuAS7dW+dwr
X-Received: by 2002:a05:6000:1786:b0:4a8:714:7ad4 with SMTP id ffacd0b85a97d-4e33f5f9620mr5200562f8f.32.1797000417313;
        Fri, 11 Dec 2026 06:46:57 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:56 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:54 +0100
Subject: [PATCH 4/5] drbd: Fix double put_ldev in receive_SyncParam on
 fifo_alloc failure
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-4-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Wentao Liang <vulab@iscas.ac.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Wentao Liang <vulab@iscas.ac.cn>

In receive_SyncParam(), when the fifo_alloc() call for the resync
plan buffer fails, the error path executes put_ldev(device) at line
3790 and then jumps to the disconnect label. The disconnect label
also calls put_ldev(device) when new_disk_conf is non-NULL, which
is always the case by this point (get_ldev succeeded and
new_disk_conf was allocated).

This results in a double put_ldev, causing the ldev reference count
to underflow. All other goto disconnect sites in the same function
correctly rely solely on the disconnect label to perform the single
put_ldev — the fifo_alloc failure path was the only one to
prematurely release the reference.

Remove the spurious put_ldev(device) call before goto disconnect
to fix the double put.

Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Fixes: 813472ced7fa ("drbd: RCU for rs_plan_s")
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index c6185f563dde..ead4ce1b0952 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -3794,7 +3794,6 @@ static int receive_SyncParam(struct drbd_connection *connection, struct packet_i
 				new_plan = fifo_alloc(fifo_size);
 				if (!new_plan) {
 					drbd_err(device, "kmalloc of fifo_buffer failed");
-					put_ldev(device);
 					goto disconnect;
 				}
 			}

-- 
2.56.0

