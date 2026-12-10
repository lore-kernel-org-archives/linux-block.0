Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862270;
	b=B7RJjt4KHtKEdVXdpQoLBWB1UqRWPiE9T8S7MnZmilZTQtvgqpUrdqRnXnWVns9k81o+
	 1/+v8YQIby+JVSjotuoJQyiWq1sZLipsIG9sGAzAt/8Om7gbpggDKF02i/u101Du/6KuZ
	 3yP9R7/DfiVv1efEB6kPdHZpqibMDUt3LCohGbnTyPZCWWW91h1WO7Q/Plp+XuW+OUGa4
	 H/PXdZlAvicJ+coG7KHpLWBlKj3lNM/6hnMQDV/5nsDJ66mbGNZDqFxeLnfjEKl65ojBv
	 3hYGwziKoJ+xiJmUCQfZ3A8lyNOFFS/5LfhkkP5vZt0qg8VHHTq0q/rPzpvbQC5CQug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=w6sbPJNChbqqPZMaSGV82yN3gcjl5CJ6wYO5o80DOF8=;
	b=XxThENfG/tabWeOa7V6hmG9mq4GfyL4HIf+00w8B+SUGr1mhm54F9i7WCca54tuHgSSK
	 drMbCrOy+sKmEzvwsB3eYOKyQC/L8d6l4E5xej6jd/F9GL7KUn63p06/fBBXRMXvCwa6g
	 EFVDniowxtR1D0AKGUDIx8rhwWnuE5lwLFya+CwvUWMLzqN0r7zW9LuoM6JSIQKcanNJ5
	 dJFlb8Dr7PrlS/ProLKLRETLWUk8r6uQsN5qNzjex5vWtj6EdAiIgnBCgOWlOcNh7hGn3
	 Jl/pKAVVF/QNGUDQc0DtmeWUF31anObx2eBdhbnW1iazzG0T572mpLDiZR5h9V/Qrww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fpNijiQ1;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A23606A31A
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 00:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fpNijiQ1
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jlD3d4Cq7z1XMYJY;
	Thu, 10 Dec 2026 00:24:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796862267; x=1799454268; bh=w6sbPJNChbqqPZMaSGV82yN3
	gcjl5CJ6wYO5o80DOF8=; b=fpNijiQ1InwPxpeqjGudpPrwIkmFQHWPNNnyMeGd
	dcABcF21HkejqbT25R5GbUloiyhJ5Uu5T0O2+W8lKie+L/nTehdcw1I2Frt6r1xi
	r2sTNPnTD4H8IS8/AIDz7kLWKrAgpDCV4z6je8ho6nZ7YRMc5JC3f80199odfEBa
	M5rNfCjqwBKWwS5JebdfdbWtYq/gsrK3CrK14YmaLJqMostnwviD57Bd7xHzPwf5
	8nidF7oAE0q9GRi58J/w1he1Jl1D18cdmldfHItZOIepKT4StcRkAPuk+HO7oI9h
	XUyqdYbsB8GK/DG5rp4s92hOTM495JMERRgrPsE8Vz1/8g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id jgMCH1piwIaL; Thu, 10 Dec 2026 00:24:27 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:f9fe:c035:f99d:1f50] (unknown [104.135.182.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jlD3Z4k9Jz1XMYJT;
	Thu, 10 Dec 2026 00:24:26 +0000 (UTC)
Message-ID: <af7b0fcc-ce58-4c71-9cd6-ee0d08dfd699@acm.org>
Date: Wed, 9 Dec 2026 16:24:25 -0800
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
Subject: Re: [PATCH v3 4/4] block: add context annotations for
 update_nr_hwq_lock
To: Nilay Shroff <nilay@linux.ibm.com>, axboe@kernel.dk, hch@lst.de,
 kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
 mkhalfella@purestorage.com, josef@toxicpanda.com, tom.leiming@gmail.com,
 gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
 <20261208072646.3132859-10-nilay@linux.ibm.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261208072646.3132859-10-nilay@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 11:26 PM, Nilay Shroff wrote:
> set->update_nr_hwq_lock is a read-write semaphore. Annotate functions
> that require this lock to be held by the caller, distinguishing between
> exclusive and shared ownership using __must_hold() and
> __must_hold_shared(), respectively.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
