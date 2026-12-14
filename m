Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211275;
	b=4Tgbg9sChvL95ubpjKdm/zO6ciRsQeOqan5PSO6O4C0Bbzg9Rimmv5+kQ47p7Oe9Bfag
	 AnxwT6emCwv7TDMUPWlWLUbVhWlvVv2BJcGm//wTre6VA2DgeJ3xu4C9b88XO3R/mw9Ri
	 LRg4v3ibTX9PQfA36c2dBKOSU+1CmQTk0fxMnytDLGrrPzIa4ngkSa68jQpxR+oNv7dOs
	 xtcpPu2zi5CDbWjsL0tEKiaPGJ47Y+lLDar5efAlV2nH3+jsrHgJ6KfRoSkSuZcu/OD2D
	 lvQ3b/3Z078G26dJ6nQX1OVj/wgZ4akj+MRneIFNkbOa+pi5A/3xd8ymir6xQURQSMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211275;
	h=DMARC-Filter:X-Envelope-To:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/UNJiJvYLoX7iMUx59XjCgAuqeT/LAjf/8Pn1KHFHdQ=;
	b=oUo/mHUmbw0MSah194ouXN2M8XDwrqqC62AJ+10+wCHdB344GoQRs9al+5/bAEPZ3MOJ
	 Wf2F1Ih0fviOth1dVDMUT9d5/wFo1BM6jCp1FFuFV6nAy8f8p4GoAiVVocv9cFNY/CAgT
	 4py1QX2vMlvsf9uHOwaja3ETcDwnRbYZD/gzIJBTyanL59YU5JrlCW9/DtqHu6UNGBipt
	 h5PjRBRF9UNdvEZQbDgfRbiWEZtizjYzVNkXlvHkVYrjO+igDPW43WQsi3dKZ/znoxFIO
	 anWkREVFqoJzpZt5OOf6H8ZcQxKOFx3k+5md+1u2QE/Sy083eLhVKD3UCUO17NDl5rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	arc=none smtp.remote-ip=95.215.58.57
Received: from mta1.migadu.com (out-57.mta1.migadu.com [95.215.58.57])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93A0E606A68F
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 01:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93A0E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
X-Envelope-To: linux-block@vger.kernel.org
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d35d2cf4515562b1;
	Mon, 14 Dec 2026 01:21:05 +0000
X-Mizu-Trace-ID: d35d2cf4515562b1
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
To: Jens Axboe <axboe@kernel.dk>
Cc: Qiliang Yuan <qiliang.yuan@linux.dev>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	linux-block@vger.kernel.org
Subject: Re: [PATCH v4 0/2] block: skip rcu_barrier() when releasing zoned disks
Date: Sun, 13 Dec 2026 20:20:59 -0500
Message-ID: <20261214012059.1487573-1-qiliang.yuan@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261126-feat-blk-zoned-rcu-barrier-v4-0-a4ab1d2162e0@linux.dev>
References: <20261126-feat-blk-zoned-rcu-barrier-v4-0-a4ab1d2162e0@linux.dev>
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

On Thu, 26 Nov 2026 22:43:49 -0500, Qiliang Yuan wrote:
> Releasing a zoned disk calls rcu_barrier() before destroying its zone
> write plug mempool, which waits for every RCU callback in the system.
> Patch 1 calls it only when plugs of the disk still wait for RCU
> freeing. Patch 2 frees the plugs left in the hash table directly, so
> disks with partially written zones skip the wait as well.
[...]

Hi Jens,

Gentle ping on this series. Both patches have Reviewed-by from Bart
and Damien, and they still apply cleanly to for-next.

Thanks,
Qiliang
