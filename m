Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211261;
	b=WKndZuUXpmDQMXu3Le22Hsj/wXr1S+Shvf+c9N4F309kQmhHjrbitcAnRGldSnJHnOJQ
	 DhR/EzI1TLZvcdR1ztYNXyXy4ePQxQYMqy1JK/ILi15Y461xD2BwIh1TDIMHNbBR2Buu0
	 Xr11D2Kr2l0svmgYrYCoLOspFrm5RcjVKKTCyaBaqoMe2f4feIpZfSma394b+5wggCC84
	 0avyM7OqhAfkecTqX3c0UbVRl9phTWlpkQEw5Qdb49Ae+bmegILs0Br0ybA97mja5a61o
	 //VlQpBqOhZcWlaZu7obb7IqiEe8XnvdjkpIdwBdg1EQx8yIrwv5a0S42+vGDtvnB+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211261;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MdI1+/ozZqeVusNo+ztK4jZpBCwnw0bYGGLY7jReBnU=;
	b=15xsk/7p5e605zcPU8QmNvwytRDS72COOhCcDeIz52OBnWhvoT8RoQjRyh2qFFe9YLwz
	 E4V0aRceRk0c42QIMFuhjlQizugeknXQ3ZhXalJdrXNmjojqT2stVhdSQRz0KMoig5q+r
	 ZLSKdXYK3MAfafWWNLEiPLFMefPf/bcEJIwj99QIOYPJV0Loz/P+eHSDp6wtubK2/ENsF
	 7MR9eGEx5oBfH0omCUgAohn29s+ANd7PTqoUmlZ4BHvr91BL+2P/99GA31nluVt82XJdT
	 GOu5jW8q+Xh65fhTZ5L8pfrfC3nL8srxHcn0j/peLQN/9FpvZoDsM2moKXePdnwG33Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XrIErAl0;
	arc=none smtp.remote-ip=95.215.58.52
Received: from mta1.migadu.com (out-52.mta1.migadu.com [95.215.58.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2285606A327
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 01:21:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2285606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XrIErAl0
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MdI1+/ozZqeVusNo+ztK4jZpBCwnw0bYGGLY7jReBnU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797211258; v=1; x=1797816058;
 b=XrIErAl0GxtGc9pc5uBtXQt5mcE+vR4+kIYqsGDYtnko15moJOjLCxTAbKUpAQ7diZ3N+uzh
 b2xAVBvF5YQKRtLQhpZb1DHGjIeaJBt62kqPsonP2c5n240mfF4AZiGUNBLeowpGvEcdN5haprX
 uTdlDjJNr6fe7LP9TTGklCCo=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e3fc2b10e4ba425e;
	Mon, 14 Dec 2026 01:20:58 +0000
X-Mizu-Trace-ID: e3fc2b10e4ba425e
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Jens Axboe <axboe@kernel.dk>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Ming Lei <tom.leiming@gmail.com>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Hannes Reinecke <hare@suse.de>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qiliang Yuan <odys.yuan@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] block: skip quiescing the queue for the default elevator
Date: Sun, 13 Dec 2026 20:20:48 -0500
Message-ID: <20261214012048.1486229-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261015-bug-block-elevator-init-quiesce-v2-0-505a2b0b1c07@gmail.com>
References: <20261015-bug-block-elevator-init-quiesce-v2-0-505a2b0b1c07@gmail.com>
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

On Thu, 15 Oct 2026 09:52:14 +0800, Qiliang Yuan wrote:
> Setting the default elevator of a new disk quiesces the queue, so every
> disk added with a default elevator waits for an RCU grace period. Patch
> 1 skips the quiesce there, which brings START_DEV of a single-queue ublk
> device from 7.74ms to 0.68ms at p50. Patch 2 renames a misleading label
> in elevator_switch().
[...]

Hi Jens,

Gentle ping on this series. Patch 1 has Reviewed-by from Ming and
Nilay, and both patches still apply cleanly to for-next.

I send from qiliang.yuan@linux.dev now; the gmail address above is
also mine.

Thanks,
Qiliang
