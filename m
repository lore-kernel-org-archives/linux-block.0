Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816733;
	b=SwuSkpnPogqpz59E0r14CR+MH7qsCFvu4hjGvrlatY53DCOZb3GIFWC2x42dN06QQrWh
	 fiKMYSxkys+1nE+UkuT4FpfvsigMxlXjd9gSmM+aiOzlXuq9ytZ2nxGK3AwpJFSzVE6/W
	 CQMa0P/fXuNW5JZ8X2f29iGj3lcK4vCYxre/R8QSNzB+sclMWoYGlEqe8WkA5XO0u3+Gl
	 5UkLunV6HCEs4FW+FXz0R3MX9O79DIzuFbYkMlmFy+bHQ6QTkqiStzElYHefkdIq9fSHg
	 JvPpm71nUXfP6utRpce6Bs4f2PJ+1H2VMnY4pyTBLM3gEXSWhaSDt4NCCg/0dxx6bIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816733;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=lsVpROFQCWDoD2Fxxp9xqQkDqIDfq47EKjQ3E2KFG1w=;
	b=F6Wi55w5yUlj/u1eC0x+O10Dgs3dhsTUUamaQCUl/eKX2+kFywsa7HZ2E8CyP9XXz6MQ
	 38CMbF0qkE9kj7ST0yIdzmbho8qhiVF0nMWrEm6k4S4EOpXuOvDgqUcORIFXjsKISzTMW
	 4XK4/Eb9mHLYpYy7QR44c9WEv/xPuhebboantvN7FfguLZXbgi5Rqtb4NTTNE4nvM1KQA
	 wgzhhOVUOoUG/YivAErS3VBeiWEZR1+4H/23K0GH1pFeQFYGW2UGC2URgwq972nL3E0a3
	 NeLKwkN4EyvvZkYrnm6taz6naJWWkkPIud3aZtlHOFrIDMwbte+Mn5QytB+S1bXSfag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B24606A32F;
	Mon, 21 Dec 2026 01:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B24606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jt12S24kCz71qj;
	Mon, 21 Dec 2026 09:32:00 +0800 (CST)
From: Daolong Zhang <dlzhangak@isoftstone.com>
To: Alex Markuze <amarkuze@redhat.com>
Cc: Daolong Zhang <dlzhangak@isoftstone.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Jens Axboe <axboe@kernel.dk>,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rbd: add "full-force" unmap option
Date: Mon, 21 Dec 2026 09:31:50 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1797616882.6B2574F1.002.4jrb7Q5zzhzc68@fangwg01>
References: <1797316332.6B20DEE3.004.4jpRzY4P5PzbrV@fangwg01> <1797616882.6B2574F1.002.4jrb7Q5zzhzc68@fangwg01>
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
X-SOURCE-IP: 221.226.109.28 unknown Mon, 21 Dec 2026 09:32:00 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B28818A.004 by FangMail milter!
X-FangMail-Envelope: 1797816720/4jt12S24kCz71qj/6B28818A.004/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1797816720.6B28818A.004
X-FangMail-Outinfo: 1797816720/6B28818A.004/4jt12S24kCz71qj/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1797816720.6B28818A.004.4jt12S24kCz71qj@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B28818A.004/4jt12S24kCz71qj

Hi Alex,

Good catch, thank you! On both request and message allocation failures,
ceph_osdc_unwatch() indeed left the linger registered and leaked the
caller's reference, which would allow a queued notification to invoke
rbd_watch_cb() after rbd_device teardown.

I've updated ceph_osdc_unwatch() to cancel the linger locally and drop
the caller's reference on both allocation failure paths while keeping
the existing cancellation before wait_request_timeout() unchanged, and
will send v2 shortly.

Best regards,
Daolong
