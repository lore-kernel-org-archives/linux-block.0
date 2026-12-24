Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=219.143.121.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075929;
	b=VyA92nqOpdDx7A9eyjcnwpDj5X5gICU/BHOJJvEX2b3xXQ2sfe991fqHTGf5Hka2oqGu
	 0OU7Fu4Nh5/hulP2yEOk/186HuPQ4bO0Lwqklc/eaf/kW+K2SNdp2ijMFFlMHTeKodJq/
	 10ZJVsVl25mi4ih5O12tGCEzGqYRCSsolxkvoNXziAGMeTxD8dK9A8HFiJKibzfFjPbcv
	 W5x1y2IEU3ql53oEfr86KzEBb0LQ0LfXHTjQxs4390BNP1UbPO6zR7l2ec7KGurboz4tu
	 I4RQnvRDUL1+MouwvHSCUTCILNz8ZnZwzDJGDj6TKbIErbT7u8txcUDE8NZzZI5lsOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075929;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-FangMail-Miltered:X-FangMail-Envelope:
	 X-FangMail-Bounce-Flag:X-FangMail-Outinfo:X-CLEAN:Message-Id:
	 X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=u+d9tvR03ImHDLDziOgDsiwYb1VxFvJo0HMerVyX8BY=;
	b=ek8FrbSgLwFUZGrxdLSzk2mKfOGM7i6BHIugTTjiGhlXzYEbcRQOkAMPqoCe4OFFWMeC
	 vR9NdYJQqlz/3l4B8DKW9h+hcdeVmLuZX+1nTos0TEbZeftqzwrrtEn56p0OQdRhgBQEu
	 /sw3sNx0T5QN75iSc9gCCVYSUIcn1j79lkBth6TitDHWcBxHqBnqoJhphcqQ1YT9MkV8a
	 cjm+X0gqa5CvjmEtAVeC5tVGhI/tSKQVlyCYKYUpHLiG2va51hzLZtVrOHhH+5IS1FR2y
	 CEyJm1JHS3uoq0YknyJqCnsyA87krTGzv8ID4UuhsV618NI5m68lyUG0fFWXXD25Ccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=isoftstone.com;
	spf=pass smtp.mailfrom=isoftstone.com;
	arc=none smtp.remote-ip=219.143.121.9
Received: from spam.isoftstone.com (smg.isoftstone.com [219.143.121.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F505606A334;
	Thu, 24 Dec 2026 01:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F505606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=isoftstone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=isoftstone.com
Received: from ldzh.. (unknown [221.226.109.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: dlzhangak@isoftstone.com)
	by spam.isoftstone.com (FangMail) with ESMTPSA id 4jvrv21gv5zdPx;
	Thu, 24 Dec 2026 09:31:58 +0800 (CST)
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
Subject: Re: [PATCH v3 3/3] rbd: add "full-force" unmap option
Date: Thu, 24 Dec 2026 09:31:51 +0800
X-Mailer: git-send-email 2.48.1
In-Reply-To: <1798029120.6B2BBF3F.000.4jvWb44NLyz4cpL@fangwg01>
References: <20261222005849.455903-1-dlzhangak@isoftstone.com> <1797901134.6B29CB49.002.4jtcFl1Vgwz4Dnw@fangwg01> <1798029120.6B2BBF3F.000.4jvWb44NLyz4cpL@fangwg01>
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
X-SOURCE-IP: 221.226.109.28 unknown Thu, 24 Dec 2026 09:31:58 +0800
X-FangMail-Miltered: at fangwg01 with ID 6B2C7608.001 by FangMail milter!
X-FangMail-Envelope: 1798075918/4jvrv21gv5zdPx/6B2C7608.001/221.226.109.28/[221.226.109.28]/ldzh../<dlzhangak@isoftstone.com>
X-FangMail-Bounce-Flag: 1798075918.6B2C7608.001
X-FangMail-Outinfo: 1798075918/6B2C7608.001/4jvrv21gv5zdPx/dlzhangak@isoftstone.com/1
X-CLEAN: YES
Message-Id: <1798075918.6B2C7608.001.4jvrv21gv5zdPx@fangwg01>
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2C7608.001/4jvrv21gv5zdPx

Hi Xiubo,

Thanks a lot for the thorough testing (including fault injection and
stress loops) and for all five points!

I've addressed all of them in v4 (Patch 3 only; Patches 1 and 2 are
unchanged):
1-3) Updated Documentation/ABI/testing/sysfs-bus-rbd and the changelog
     to state accurately that:
     - writes failing with EIO after "full-force" may still reach the
       image if the OSDs receive them before the client is blocklisted
       (and without exclusive-lock nothing blocklists the client);
     - any held watch stays on the OSD until it times out, while any
       held exclusive lock remains until the next lock owner breaks it
       and blocklists the client;
     - this also applies on a healthy cluster, and mapping the same
       image again on the same host without "noshare" fails with
       ESHUTDOWN and takes down sibling mappings on the shared client.
4)   Noted in the changelog that deferring list_del_init() until after
     rbd_dev_image_release() causes a concurrent plain or "force"
     remove during teardown to return -EINPROGRESS instead of -ENOENT.
5)   Removed the now-unused ceph_osdc_flush_notifies().

Sending v4 shortly.

Best regards,
Daolong
