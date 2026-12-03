Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316127;
	b=NOVbwUNCI/xA1n6y0FembJ8UbY71khFgFUzmWJ+7h9eIBinjKzxFiKAb9pvjp89M4xjQ
	 2dhHqY4FEmraBI5fDBhC6buvC9qtbCsuVgaKvCGLoU1sCK81pr5gYeYO25k8dck/ATNhR
	 QoKZrh9iXv+SVPtbV4hbLpjWDXJiNEvaektWQtyoZqJHG54pJW5qIg2T6jl+0fAwqIoUN
	 2rf3lBExWZYlkDLM09XXkLs2chKyGDulUhtPaaQoUc0yt8rJDQBRGT03dvx2p/nd6Wle5
	 hU3jv6Xj94kvpSE8CA2NNDeOAdbQmKN3NTycjp1Soen0zvC7V+y1caSaEw0IRteGtwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=z5sV4USl7IoNh7QVrJAQIDBFxUFi6O3/4xC+rr59+VU=;
	b=ePuXe6hR99aA2L7I/c6TjvDsdmK+75Dm2tJxcROFR0rrHuukdVRAti0jhRcI+vpshCqt
	 64i1kkRqoDMtmqCkfHHp4hGIdoMJGJxYZf/8KW5XlVC/EbC6NTmuj3iq7mjGchwHqMaGp
	 5zoNpwkVSudRqkucRpmnPNuGesG+qyh2TbC8SwrgVVGObLQP4dybHecZrOnCjfQEYelTD
	 t+lMT9da1HHzWeQxBgXDPjivz/+j+VU6qgCBmNc9EXM4kVIhhD3GZYoUPoPsV0oPde3Xr
	 Xka3CUTSm/+71QypCN+sUCXt7G816z9se6krDKKsZzzIjyamDX9xDfU0DbK+1EjcOIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Bknf76GE;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83637606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 16:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83637606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Bknf76GE
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jgL4v0fjYzlfvq4;
	Thu,  3 Dec 2026 16:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796316124; x=1798908125; bh=z5sV4USl7IoNh7QVrJAQIDBF
	xUFi6O3/4xC+rr59+VU=; b=Bknf76GE/1pV8bDBtGln+XnN/tcroTmh6qM8jTKP
	s5Ti0/thmjwLXsTw3sUp9NYb4m7beOF7susfy9rBPRtRcLdgojMMd6o4tsf83SdY
	s8ATrRlqPm0HgXJlVDDgHku1vq0YCuZCDWB7IkW650+RvrcfvA/e7tax4QYk3LP9
	9flLl4d4eb+ADG54gF8PjynxoFp8xqh5TfMHvqRWDLAv2IlgoffDJU+r7h3iIVFC
	vKHPqvmD9KkMxJ5lG4xhtVvCv3+1W0xkidqrkpSwgO358dnQj701ui8L7S7Rl/kv
	G1K/CxekAJ7o4BmeWuy0vBM9zKADUBp2qUk3bfELtwRPoQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id u7r1Qxi9n_Sc; Thu,  3 Dec 2026 16:42:04 +0000 (UTC)
Received: from [100.77.36.205] (unknown [104.135.183.85])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jgL4r3kWVzlfvpH;
	Thu,  3 Dec 2026 16:42:04 +0000 (UTC)
Message-ID: <e6b05c8b-bbf5-4f4d-b0ca-ecddec705294@acm.org>
Date: Thu, 3 Dec 2026 08:42:01 -0800
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] block: remove unused blk_mq_free_sched_res_batch()
To: Nilay Shroff <nilay@linux.ibm.com>, axboe@kernel.dk, mt4022@columbia.edu,
 hch@lst.de, mkhalfella@purestorage.com, kbusch@kernel.org,
 josef@toxicpanda.com, tom.leiming@gmail.com, tz2294@columbia.edu,
 gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261203152318.654390-5-nilay@linux.ibm.com>
 <20261203152318.654390-7-nilay@linux.ibm.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261203152318.654390-7-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 7:22 AM, Nilay Shroff wrote:
 > blk_mq_free_sched_res_batch() is not used by any code path.
 > Remove its implementation and declaration.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
