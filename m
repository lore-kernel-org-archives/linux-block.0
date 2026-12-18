Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=183.62.165.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607068;
	b=nPE02p6mb/nnJzxuuce/Qmm5QFWFrRZ15Xg6kRU96Rrcz4hlkOT1sAXdWPo1GNvo1QoA
	 Hc3AJ3mliOdTaeh+WZ79MXzaAHPZTD+jkwIeJ/vsdgX3BKYItiHxM2AnIZiSmgQzEMWhA
	 M7jxQ5e3rTfxoxbAKHJRQQcBtNoMfr+ivyEiR54hQsoR3Y6p1m26UeNw6y5dGLo8qyZTf
	 AZRCfaLkeKvELytR7YqvRTjCWX2orj7QGEjzPGGCuezZVrGJifgrgndlkWim9t+VN01lt
	 NApsgOudmZMOL/NVwAykL4D+RNloKmKg5FdDYjY5sY4UUxa1lzUQ7Hzgq9TH0eAvHjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607068;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=841VEaHzqpcUPe+A2CQJuaJvkd5tcGe8FrELiYbN6wQ=;
	b=GW9xa1134i3N067lRrgy9mbqG3M2yj1LYXAHUcR77s5/G5U/fCmkbrusJ/6Fm7SzzqcA
	 u9haGaxSTHN//CNSheS7UyJde8uqwS3G4J8DysJvqVd3YEzyfQ+lZWTUBitnRY0pO9Z+X
	 4g+yNbqv8NmnaOXHcogvJ45Su3Dn3j5HOFcTEpvh/0HP7pf/JAjHCK1kz3qaUNd0nat8g
	 PsjQAXNh9pW8bcPdolvUrsBYw7RIS3HqLvjCcquaUmpVhGSgYrk+kMHG2wt9qzV1Q1zn7
	 a3Sl2pGFvUayskOY08a46yxSDsrQEpTrxIjwMnGi05/ivx3kDfoNJU1gjmpLuJ7aftA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=CxBhgBQf;
	arc=none smtp.remote-ip=183.62.165.209
Received: from mxct.zte.com.cn (mxct.zte.com.cn [183.62.165.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800A0606A697;
	Fri, 18 Dec 2026 15:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800A0606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=CxBhgBQf
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jrWVN54YCz5B7RP;
	Fri, 18 Dec 2026 23:17:32 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797607052;
	bh=841VEaHzqpcUPe+A2CQJuaJvkd5tcGe8FrELiYbN6wQ=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=CxBhgBQfQC/eNut/I0pwYq0TJtw9YL93es5j7Yq7BMddhdK5gJC47/OxhkEovwKRS
	 lcAcSA/s0cDWC6VmwRctMuMt9O1GxbTRB7qWI9nKT0G02m/+QV+HSTFYNiQcW9nPBp
	 vn/u9LJfxw3CDmCNYVVlqsOYNBX40myaUkhn9YmK5pzfatcnEYKlLRnbgODmFoI4HA
	 6X7+LJ1M01+b68EiJy9Lmbbu9phHvy7dlVesDP24UzWc0xIC2BttaQ10pUcV1XMlF/
	 /X65VEFBHnmA0HtRhqzPHVlg/EL0NJUFHtm3jupfn7RbTVyn+wj7U3zj60iNq5u1Hb
	 hF/pbJpW1NkPg==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl2.zte.com.cn with SMTP id 6BIFHVxI097474;
	Fri, 18 Dec 2026 23:17:31 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Fri, 18 Dec 2026 23:17:35 +0800 (CST)
X-Zmail-TransId: 2afc6b254e8fd5d-8df28
X-Mailer: Zmail v1.0
Message-ID: <20261218231735130D7a-smU4DkmCPBskBHpJQ@zte.com.cn>
In-Reply-To: <202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn>
References: 202612151506363504N2QOwB5zywEb4ibd879G@zte.com.cn
Date: Fri, 18 Dec 2026 23:17:35 +0800 (CST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <tom.leiming@gmail.com>
Cc: <axboe@kernel.dk>, <linux-block@vger.kernel.org>, <shuah@kernel.org>,
        <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCAwLzJdIHVibGs6IGNhbmNlbCBjb21tYW5kcyBsZWZ0IHBlbmRpbmcgZHVyaW5nIHJlY292ZXJ5?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BIFHVxI097474
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Fri, 18 Dec 2026 23:17:32 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B254E8C.000/4jrWVN54YCz5B7RP

Hi Ming,

I saw your series:

https://lore.kernel.org/linux-block/cover.1797567835.git.tom.leiming@gmail.com/

It supersedes this two-patch follow-up, so I won't be sending a v2.
Thanks for keeping the selftest as patch 5 and keeping the attribution.

Thanks,
Shao
