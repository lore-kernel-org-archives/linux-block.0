Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185222;
	b=kpyISUOp7+HxFqunvWTflDN1uIb4ew5GIB3A1nymQ4rD6nSd69i+L7E4ECGTI4VBbm9F
	 E8RA/bUpU606CALT0TM3WXdcyRerJkL7ocVtLJARe65oSuHjHxgXMlqI4mAKhalaS8WmZ
	 7Jdpa79LPGKLu15WozUl5hkDMjKMlRV/8vzy+aYG5v9Q7IAyZ5rX8BjVKm4agrEjPTs09
	 p3dwe1a0hnWcImYwAdyVzhsrnfKrGPwnWx6ZbPcc/q2nZO6EE7Pg3djA8+lafaMWI24uv
	 tmPh25jbCmwO1AaajMJMQ0sSgUT+PBWXDZNG0cOI8qZ/X2Ly8K86rXGmzc6uz4qHulg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185222;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=rAKrhplluB/Jt6Q6YlaBHYoSZIf7IFJbNl4Q2KOp7rc=;
	b=q43+Zbss3ncYS7dunqR/cVX5obESUvK5XvKVuiK0GkfHKKr43WdY55FNYx0GPA2O17W0
	 ACpu6zUWeFwZPWpiONtaQvBe/yE84e8eSuOpafIuZG1AW24V3wQWSN3yHJxkCihBze4kA
	 IRrp/3bHW+N33EmkVFP81lywgW9FDs/gsDPXT57gS+l8Oxa4vaXtkwBh5aZYTm2kLDph8
	 msaqCxmcj1Wjj0yYOc0P0LokogoQEyxadeKl6SLmZBgow3w9z7CXcDisF2cK+LTSA9Fg0
	 aCI17DvMOuXSSEeZUwlgLBzXaBVRqr6dDj9gdG43UW1MLuw6RVFQGiutjHLtSUpy1cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C19D606A31A;
	Fri, 25 Dec 2026 07:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C19D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jwdJj1LRZzWN3;
	Fri, 25 Dec 2026 15:53:25 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Daolong Zhang <dlzhangak@isoftstone.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Jens Axboe <axboe@kernel.dk>,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/3] rbd: add "full-force" unmap option
Date: Fri, 25 Dec 2026 15:53:11 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1798173758.6B2DF43D.000.4jwY4Z0Q7rz4SGky2@fangwg02>
References: <20261224013158.3127796-1-dlzhangak@isoftstone.com> <1798075922.6B2C760F.000.4jvrv44P9Lz4894@fangwg01> <1798173758.6B2DF43D.000.4jwY4Z0Q7rz4SGky2@fangwg02>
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
X-TLS: YES
X-ENVELOPE-SENDER: dlzhangak@isoftstone.com
X-SOURCE-IP: 221.226.109.28 unknown Fri, 25 Dec 2026 15:53:25 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2E20E8.003 by FangMail milter!
X-FangMail-Envelope: 1798185205/4jwdJj1LRZzWN3/6B2E20E8.003/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798185205.6B2E20E8.003
X-FangMail-Outinfo: 1798185205/6B2E20E8.003/4jwdJj1LRZzWN3/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798185207.6B2E20E8.003.4jwdJj1LRZzWN3@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2E20E8.003/4jwdJj1LRZzWN3

Hi Xiubo,

Thanks for the review and testing! I'll address all four points on
patch 3 in v5.

I didn't receive your reply to patch 2 in my inbox and couldn't find it
on https://lore.kernel.org/ceph-devel/ either. Could you please resend
it?

Thanks,
Daolong
