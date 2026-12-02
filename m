Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250792;
	b=p4tjH/V/MEl1gnFlve5cXlnkcJhoz0npm3GTRlRToS/WKwI6fz6jJvit1NrHGvT0wRtK
	 Gj8+PgaNOCB0V9WvnZ2ZhGUNa/lWyb7EVLoA113wwcJSTYlQbxPIPvhdTIi2QdC3IWKZH
	 DFHCRnXIMF12E/V7hP7fnFMB3vCPbWPA9X2Vp3NgIbQO9IJLBmc7oG1dWSYKdTf0spntM
	 D/4nQaKB0c+qzcvKAIHcrGE23YvyKWJNTfgOFDxw5elHDzTFLABC55B7rBWhJb1ajaH0a
	 FtNlBP9BTUF/K3yydOuqCpccYmgl70H5TCMsb0SG1e99SA1Du9NyleLgz4CtDHMor3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oJ/FrkVhjYVgMiJkVc1F3oX16c1kgjdIWzrlVaOG/zQ=;
	b=ccPnCpMacTt0VD2mOTMhME6tJRJ/f4AB667tH2Mpc+oJuw3aerbQTMuU1kfg1/gjKIM/
	 wRpELl3B9TLvBH/kZoHQJfz5Axi8Tau05GUI1R4HOoTyTyiRfJRrfKrpa3u19RC2RzduR
	 VTRFtE1U8Ozc2KS2+SwKJk8o8Y7N74Q5noInNO7uwGjcv5CBlkjor2og14lJGIMfPboJV
	 lGtbeJnBmtjGVKB92bFrJaWKEbuUqmCQKHMYRDjopRwDfbBTi2M7KIA5hQ/w7K2OZicZQ
	 WTzPmAgcEr7YUNEPjFrqpG2rLoHOvpysBi+61eQDNWnAJp2/sGK8aWtjD7Elvmlp6sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvWOxpSU;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7067606A337
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 22:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7067606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gvWOxpSU
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-843b6f8e2c7so12526056a34.1
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 14:33:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796250790; x=1796855590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oJ/FrkVhjYVgMiJkVc1F3oX16c1kgjdIWzrlVaOG/zQ=;
        b=gvWOxpSUkCe+07h2h+fiT+puZ6Vmqxywg5ASVau/J+D3xRQkP3fdVBiPotfe6z+1nG
         hdqO1YPNy9FFBUkATmlJ+bWozVTwSVqv8znZRg0Dpn3O/kgdYsI5TKtJyDxw3VWCGRfp
         9/8ZaAAkwnAqWT7ZWYt9tg6DZzfsi9sVgYuR5el/70pVBaf+tfGxmREWljvZehnasXiP
         pPMInWBpmioIx0BRQbgGr/xFUNPYUeszXu6jVrNr9m/0GVSPn+/Sr5QNNWT5p9NYEs8k
         R75vE+WXvzqV3U8NzxW7J22FBosPNyoZI6VQy5RFn/ojW2bSfdJlaRaHVRiGm24yZ1to
         9kHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250790; x=1796855590;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oJ/FrkVhjYVgMiJkVc1F3oX16c1kgjdIWzrlVaOG/zQ=;
        b=IeqJCx5YCj29fr3/GvJfBPnjfXnBayIMwZJ9y5qCCifcRUurFSRd/wuO70XMrpJAaT
         XjTMwROoVNaikeAmVMtR3oDzeNgTanp5BmpZKBfn8aPaszjyXajPyMyLKpoZwA0oolM4
         hdtkOJhOXNGCLArAYB409enRPWjmbSx50RdSEE4N5yBGuEPQeyi5kmirESWF0ykFLv4S
         V94quvZfJQvIxyH3PChLBjC2236S6hinvaPOe1avKzMHFVWsVou81y7Aq3IkLtcrOkMj
         3aNCFwcE9ZFcTSEahgj02TNHS4izCivZx3nOtW4cigN50bqCWRXQYL3Tjc3AJ0Gy3uOc
         gCxQ==
X-Forwarded-Encrypted: i=1; AL+hErGRzKlDDYEDvoRauWyBynIQgaD4AboJECrsYf8isCPdemOGokgNzLuIjWMbTp7tNil62OM2jzOK6/kVDA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+dZ6SRVXno5kR9KI1uXbW6S50lfTU59QTTdxg9KL5I5M827LQO
	kQ/689zU5KvU8vMySPg9QWbmd8ta78aaEx74xThRCJbhrJwDRKFZnIoK
X-Gm-Gg: AZFdTZfgwWGOnRJTgses0TUIseSLYmKAa9eS4TyQgNYpQ/rCDWckSNpgZnozLd5rur3
	s5LdpGcoGjIgkXOUc3iWaJX3vc1bw6vBhQaUCYZg//EOAOvO0xXkzzGcvNuikXQ0daDwlFcEu8F
	2CJQIWnfFddT9fArjZU1FQTyO/2l8ngMB4S4aOABLt9jySnreCO5Lv+aT2PQFqRZqEnMJLVr9Nu
	Mrz5Tkwpz3ExcT/beYuHEcdjYGWNCbCcuHZvZeMdwVXHCb9VbsVuv2nJbGlC0kvGrXfB+JMyiBT
	KeLawnl99Tk5MquJlJORXQ8imhSJHDpbpXYj7lLtmjfzJvBvjwpaP5XFHm7uptlGVx2JBd37t4N
	j8FIlITYgsgKeQ54qjvDO+n+CJ3DUmaZ2Dt8FgVWEYoxONZKc24HE7vPavgaCISF7t5ukXwAL0k
	Yn/FfwmvSP0mU3zLeWf5+3P3On2ysYbdfC6Amx+I3VHLBM0M02xD77qJ3A6iCR6ENkibtmre+P8
	RKdXL/QuHG7DTbtZgUVRcaK778iLhvFX18lUngbo4oKUzrg1EEJShQzdM1lKie0UfbnymDcYWyV
	LPigP3CcYNa+Ur/yfj6iPB91gL2yUO/KeUBsq3Ei+sTS
X-Received: by 2002:a05:6830:2b11:b0:862:a48e:24e1 with SMTP id 46e09a7af769-863159e0b2emr41586268a34.17.1796250790667;
        Wed, 02 Dec 2026 14:33:10 -0800 (PST)
Received: from ise-alpha ([2620:0:e00:550a:642:1aff:fee8:511b])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8639825528bsm14643585a34.1.2026.12.02.14.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:33:10 -0800 (PST)
From: Zijie Zhao <zzjas98@gmail.com>
X-Google-Original-From: Zijie Zhao <zijie4@illinois.edu>
To: Josef Bacik <josef@toxicpanda.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: Prasanna Kumar Kalever <prasanna.kalever@redhat.com>,
	Xiubo Li <xiubli@redhat.com>,
	Ming Lei <ming.lei@redhat.com>,
	linux-block@vger.kernel.org,
	nbd@other.debian.org,
	linux-kernel@vger.kernel.org,
	Anh Nguyen Hoang <anhnh.4work@gmail.com>
Subject: Re: [PATCH] nbd: use sysfs_emit() in backend_show()
Date: Wed,  2 Dec 2026 16:33:05 -0600
Message-ID: <20261202223308.1473681-1-zijie4@illinois.edu>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201-kbug-l951-v1-1-71c8ab366542@gmail.com>
References: <20261201-kbug-l951-v1-1-71c8ab366542@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

From: Zijie Zhao <zzjas98@gmail.com>=0D

Please drop this patch. Anh Nguyen Hoang sent the same change a minute=0D
earlier:=0D
=0D
https://lore.kernel.org/all/20261201-kbug-l951-v1-1-dd4985088130@gmail.com/=
=0D
=0D
We work together and both picked up this bug by mistake. The two diffs=0D
are identical, and Anh's posting also includes a KASAN test, so please=0D
take that one instead. Sorry for the noise.=0D
=0D
Zijie=0D
