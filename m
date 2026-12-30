Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595166;
	b=xiXQ0liWoDiTegbL7cl9cPl1J2XgaOvYt2m56zEXxniGP0Avg/pwkbJl/fiSyzA2hwKO
	 KxhwlC9q3xsntFNdPohefWNRLLZJpPVg8aahI9cUhzrSfvDnPgFDdJrY9UOCUY6WMCyrE
	 Wg4EOQZosyqlUxxn7asI5vP9ULcs0DLwdkw3e3dQAYwuah55nrbwhbFjmv9Np4mPyZv1T
	 LrLMTvBGkol2sqNdu3DD64zIGvzrRCOotH4CS4OV2EMi7p7Fov4vhjrRE7hocRWSBnNl9
	 xij38GryuN7+qPfmHCoT4mp4niQKoVzG7zr0og0vlCXne+dLQERbnmQ44M2VZ6KbltA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595166;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=KA9teefI6xwKyLTtNxyVyRqDAQxcvO18/1+8mLMFjk8=;
	b=OJ7UgEzCTN0u4HmFXjHeC+9130W17i8yQz3wVnNRmI1O6YD701TJcKZxbI+Mu59z6+SJ
	 +5WyKUwlOrfUBZw6VUdcJf3b8pCw3Zwwundd0zye0qc/6maT7/EGnJ01CwFnNYSdmhJSn
	 mqWNtf1NQcayeHQDyxyh/rqv18Z9A+qWXlaZs96Aj1gCGJ5hC9HXojqz2rosgY2Zp2VvM
	 XqoylAYy6wHZXMcIgAAbKss9cLJYqPmPT5xNYuuxyHCxkOLyppnQ8o4Mdqy+/maOA+DF4
	 riNK36mvGXBWCrb7/ka2gP5Yzyamf89WMp9bnq0+BrlzjHvLG706jgP0mdJRMgG3vlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C679606A31F;
	Wed, 30 Dec 2026 01:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C679606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jzXwW14JJz22rn;
	Wed, 30 Dec 2026 09:46:03 +0800 (CST)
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
Subject: Re: [PATCH v5 0/3] rbd: add "full-force" unmap option
Date: Wed, 30 Dec 2026 09:45:56 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1798541977.6B339299.001.4jz9Fj1q7Nz4SGl01@fangwg02>
References: <1798419706.6B31B4FA.000.4jyJ2L1kvPzf7R@fangwg01> <1798541977.6B339299.001.4jz9Fj1q7Nz4SGl01@fangwg02>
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
X-SOURCE-IP: 221.226.109.28 unknown Wed, 30 Dec 2026 09:46:03 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B346255.001 by FangMail milter!
X-FangMail-Envelope: 1798595163/4jzXwW14JJz22rn/6B346255.001/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798595163.6B346255.001
X-FangMail-Outinfo: 1798595163/6B346255.001/4jzXwW14JJz22rn/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798595163.6B346255.001.4jzXwW14JJz22rn@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B346255.001/4jzXwW14JJz22rn

Hi Xiubo,

Thanks a lot for reviewing, testing, resolving the rebase conflict, and
applying the series to ceph-client/testing!

Best regards,
Daolong
