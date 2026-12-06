Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600408;
	b=h2Al+Qiq8OlrMOnav7Qr3hUyN2qUpbZmF/G9Ll8+5Yi5RZMRmDO5/zNQaXKuAgpGh26x
	 kgURd7OwNId1yj9y7pwVd+YhQn+sSLIgSiVz1eB9LuFZcqtLv6TkWLKvbrD86JShvNmjh
	 AP2+vm7VIy3C6nBnJ73HuA+q63AvozBFBuPI1TfXonvhEGuzbGhUcRLpjO10y/zx2dXU/
	 oJLS+JGd1eapsWaMoXe11vO+Gm2ez0EPqBsRRVCisLfWat3jIXu3xEkQA0AW7yPy9WW3w
	 F4HZp7VwUb27nKJuMOPn9NNoDiOUcgiktB4dpNNHCaLKepjeizYZZOxLk9LWbZM3vQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
	b=u/igDriIzuMBFO4XRvPmF/X6qToB22kGwbv5YjqN6rmWFG2v50VWDKjSXVw1Zr4snJFS
	 1iZy6WR2kX2/2jIvZx5w/8j5If1k6cDZ3vo5Xb0cMWRDWPEC5Jf8Nos04F5kI114rS/Mh
	 I4VIGqKrmBQhTgp2RTa7sHRr6H/JNCLXww2oRHdtbJSRczoxHlwWLh7vLbRnuTUPtLu4l
	 swOt4rB0doF9Daw6/3WfxIovjVAr7JfajNBX8Xfbo8XyNv2aH+4ng6lxo3F4HVFQsBd6+
	 10geHxRJ0Wd3npAuv97vAWxGQSDIwVg8Vir0kK5LEY8BmulxNvO2qAyGRoFlbX5vzuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=wwlwERDU;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00448606A337
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 23:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00448606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=wwlwERDU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49412eb1474so1439836f8f.3
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 15:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600406; x=1797205206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
        b=wwlwERDURSY7gPlyiQW5kV6qbt02bgNJiJtGa7cempADE6J8fEx8D9nGmkWyVdY5y5
         cfgnSGegIWUdcQ4o+PSpHEBh+CURf00jlXoRwO7QYptLnOiIVlEhZHEh0+wYYyYZSE4w
         gl8xW+Sa7ddEJgYxSkhcA8WGrcN3UOHMhDAKw2shdZJO8brsIAZygpgl6aGJ76RsxwLC
         u35sk5FQu4QG/4YRGKchclhvRomLw0QB4FqC23ZnzysXcZTyUC50ITJn/yCUJH90imRu
         N/S0ZCWhl8qkvd1wajkjIZRzsnoVEuE5XRV0j5G48AGMvOcmvvWXL/7uDYutpA5Pw9WF
         +Sxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600406; x=1797205206;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
        b=yQlAwQf7lYG+F8eub/xxlMwIK0GDSJglbtjjGu/CcCMj04RCb8Q7PLYFSHWd40f1M2
         M/F93On4TK2tMGyPPNEYW3ir//VGer2/2TVVxKZTudWR1tNHtsPHj0VOelGh1fgfwPiC
         xRB551nQdleih6Met452SDpm05oeQPChqPcBB1SoK/VghRWvR0RcXZWzdGleqHA1Ms3i
         Od5ee+N6ZGeAYiNCtlkDZpzrcjCCtJNF5qP43josRcdRcMZgFwt+p6NU/VYo19LKQPqo
         qS66qfreak2CMCJIMYOVu1mKDXry4YWT1P2LAWNGrqiNhB0/wNXdxShyYL1elXdPgnLJ
         Gtbw==
X-Forwarded-Encrypted: i=1; AL+hErHjtqyAp2ew+UzgmVClIUwFtKZBwGiiPn8Bk+5q3GDAdPg2i697X5S/iUdz/dABOb+WO1+ewz9tdROtXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uECkFkdicDgNrHvdvB7QWEeWsAdz2VeH8cKqIy1AJWNquzuWi4U
	eviT8kwmq0ubKmLGjJM0RviGTCA+lISsIJoU8W5APMErA07pHaKDM6eLzfjaODTtjIc=
X-Gm-Gg: AZFdTZdNsAriMSTeTQLhppoBIVmyT58akcy97q10FrfrJDeCa/PQ4RPm9kcsGPh775N
	sQ+hZsfmKM93Kz49Oe8J145gHeFVTG5woG5bw/Fx3c5u6dCDDm1m8wJpUMTlUZ6ifpaiAJK0QsQ
	QMjhtSyh+B68BR1WH4SmHypet8YhdIjMLjbftVIKXKEUbTSnvAxbK73xMJAIcP+Dg7a4S8IUlRk
	i/SDZ/cW08qWhimV3AV6Cx1lWOAB+Sl2FXHc1WxdtYrLcAwXlWgLbwBjlzmUXqfZSfD+Kr55snC
	FLcGk2xcQVQMz9LZHbgkdvvWio2h9Ffcl5lDiebZBHwbMd3Ct8SLifbhJe4mMa3DLfrlRcdElcB
	qL5YOwrtqU60FfzWKecEwgL2Urmpm9mA67UyXnH9ntNsy98IO4yjadOHVcoIzxPHkXgLFhQj8ce
	UQwVySlcSxkAhfOKtKcULdNU7d5/HW/f4IPBx1NYRhnxlDiWBcTQNnRMJLu4e7UUAINqNmF36be
	vz3DWt4+LdXOLItoU1IfeSvvAdXkwoyA70GmXCuQH9YJWFeIBxKPlkYhlLMhmztKrgueeOka+Ei
	pZ+MGdHsdSGr+h5P8QpAXwGDQEUXM9L0EOuJgPrDRaoNw5+NA5IejZERrzR8N0t59AlGPDrevw=
	=
X-Received: by 2002:a5d:5888:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4d1ec91ac6fmr17331908f8f.51.1796600406407;
        Sun, 06 Dec 2026 15:40:06 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:40:04 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH v5 06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
Date: Mon,  7 Dec 2026 00:39:26 +0100
Message-ID: <20261206233942.344522-7-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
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

NET_HANDSHAKE is available only to the subsystems it lists: the SUNRPC
client and the NVMe/TCP host and target. The DRBD TCP transport uses
the handshake API for TLS-encrypted replication in the same way as
NVMe/TCP: its BLK_DEV_DRBD_TCP_TLS option selects NET_HANDSHAKE.

Add BLK_DEV_DRBD_TCP to the list, as NVME_TCP is there for
NVME_TCP_TLS. Otherwise that select would enable NET_HANDSHAKE with
an unmet dependency.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 net/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..db53f7474b7f 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -92,7 +92,7 @@ source "net/xdp/Kconfig"
 
 config NET_HANDSHAKE
 	bool
-	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
+	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP || BLK_DEV_DRBD_TCP
 	default y
 
 config NET_HANDSHAKE_KUNIT_TEST
-- 
2.56.0

