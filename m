Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419716;
	b=GBjLoTrzcsqybULA1WdB+bk1Ys3s2vNK9pJnHb+1UKSkYM3aE4gfO65MK/+Dg2wR0MTP
	 zKVZR/hkpvj/8Ak8Comocy3277fMqjjUXSd5FFxbBKJrp6ikQJXhqXCHSxE1opGyt6fL3
	 sazrxQ0r4gzFlvUsFpyq/9UjJdH/7PJbimbQSMrPjrUrzHrrvLgQaoV4N8IWy8jKRPQjN
	 YG+0P2b5cQAPvGkU8C6lk1i1wnRNy5S9c8bZNcbPVrfkBbKmSlbFTZ7VvT1KI0TROsxl0
	 FglICs7VwhNH/sCmnKJu2eY5xX3ijteey1HemU0PbCzKpX+2JyPe75ywL4nddbPfSYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419716;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=AutJh79QTrcOS3lRGlHI1eZpX/64Abed/K/ULzDSPhI=;
	b=CuZAhq7+eNOKTwNU7xAEkdtrJTyeV+RQF+IFWtdq2rjT0JGxm+0CmXTxpBsl9tth2K7e
	 t00zTcCTaWXiPepxA2GsKOohamaQejBd86TE243DZYE/Yy2zqzwfw6q8uxLn9kQAo0Pgz
	 W4t8G1dNBYyPitaiw0aLcc+IIU5AMWZpTgl9EdPSiysRcsgRBGWGFuAdXsUDD6VUo3ovr
	 yBkZcYrjacMZ/u5fm8yN9yHSm3jjuhtCDTn6f8JPKtBf2f1fDKeHWj+H6pyNsfsgf8fou
	 +iminZXWonlKEFzm/s69ru4Bcz6DGWKnodHKu6rUPeIKsgCmQxAOKefEgOGFdV67Jhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD44606A32D;
	Mon, 28 Dec 2026 01:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD44606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jyJ2K2Jf0zc68;
	Mon, 28 Dec 2026 09:01:45 +0800 (CST)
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
Subject: Re: [PATCH v4 2/3] libceph: add per-owner abort context and abortable helpers
Date: Mon, 28 Dec 2026 09:01:33 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1798188465.6B2E2DB0.002.4jwfWP5w5wz4Dr8@fangwg01>
References: <20261224013158.3127796-1-dlzhangak@isoftstone.com> <1798075920.6B2C760F.000.4jvrv40J8Vz4DjK@fangwg01> <1798188465.6B2E2DB0.002.4jwfWP5w5wz4Dr8@fangwg01>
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
X-SOURCE-IP: 221.226.109.28 unknown Mon, 28 Dec 2026 09:01:45 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B31B4EF.001 by FangMail milter!
X-FangMail-Envelope: 1798419705/4jyJ2K2Jf0zc68/6B31B4EF.001/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798419705.6B31B4EF.001
X-FangMail-Outinfo: 1798419705/6B31B4EF.001/4jyJ2K2Jf0zc68/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798419705.6B31B4EF.001.4jyJ2K2Jf0zc68@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B31B4EF.001/4jyJ2K2Jf0zc68

Hi Xiubo,

Thanks for resending and for the great catch!  I've updated
ceph_monc_stop() in Patch 2 to finish any leftover async generic
requests (with WARN_ON(!req->complete_cb)) and included it along with
all four Patch 3 fixes in v5, sending shortly.

Thanks,
Daolong
