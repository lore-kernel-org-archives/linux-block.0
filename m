Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.130.215.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984545;
	b=V6HsXJM6Mi5AP1a7TNj6dVGeFhhJPL9v665K3XuHsYk77dajvyeBPW5+c3BrJzN7eYyL
	 eaM2BH4QLRXplnUF9G+bDPKLiEAaZKDYQj9dLL7JX1hFm/kO7TZkAXgAOb0DOUU0rErzc
	 5lr5xOIvPUXzbRMa+9hqMvT8RV+UgSQexhXirPMvD1NdEqCBHbhhzccCh3ZzWwd5rUA7h
	 dsU+Oml0hCyjJrmPiJeAHHMCeOVJq04blHSuRw3aetCdNIRqya/5EIdMD+zrnvLCIHERs
	 ZK63naHgFT76My7UBSnaftZaJ/UrHZZ8uh820Xa0SgReOaTHWExabnK7AO9/3FcozYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984545;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=WbnbpodUJ0Tf+W4aA411TW2+Yy+yVORZRMo+Yf12qBY=;
	b=DhMmZSWPai0+UIafsdhklxEx7flYmdkxLy0EAQkT52bUnRQSSFORlnQthIUZPg4v2+UK
	 H3FBkBrIKJuqb5d8qJHYnQY7/DCKRiEAHDXD6nV4aEm2q4iUv4Y4STNu4YbwNoFhmSokk
	 mLotFTaHjjTWxZYwkj4wSXg2YN5ANdhkXgLA+GHQvM8H0G9ncciQeyZkHHTdHTP1YJDlY
	 CmfPl7KN6GoMWL2MUhiEWiynTWp1iPZ8Ds/r0lo6bzt2DMubLPDW3xzw9WqvtEOnbFtRP
	 AEFGnQt0LHhQtqxfqb6u1WTd+WtPesmQArFYj1zRt4TzK9NfknBYeryYzoDU44I5N6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=xenproject.org;
	spf=pass smtp.mailfrom=xenproject.org;
	dkim=pass header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=aOrTTI2x;
	arc=none smtp.remote-ip=104.130.215.37
Received: from mail.xenproject.org (mail.xenproject.org [104.130.215.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D87606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 10:22:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=xenproject.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xenproject.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xenproject.org header.i=@xenproject.org header.a=rsa-sha256 header.s=20200302mail header.b=aOrTTI2x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=xenproject.org; s=20200302mail; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date;
	bh=WbnbpodUJ0Tf+W4aA411TW2+Yy+yVORZRMo+Yf12qBY=; b=aOrTTI2xKzYufNYZhJ4A7ruZ9k
	UwMDHWm6W2DUovnGjEdBhcdF84qm20pCkt0UA5DlnddRiIxQJXGpu6hWgNp2UBlb5+kPHlghiANf4
	XCA9u+EdS1Aejz+eGkaVFBiOo8XBILR2zm8rHXTXNOuRNv08AVjuZoAal4Xdp3phOLGU=;
Received: from xenbits.xenproject.org ([104.239.192.120])
	by mail.xenproject.org with esmtp (Exim 4.98.2)
	(envelope-from <roger@xenproject.org>)
	id 1xbxlf-00000007hrG-2OvL;
	Fri, 11 Dec 2026 10:22:23 +0000
Received: from 224.pool85-54-217.dynamic.orange.es ([85.54.217.224] helo=localhost)
	by xenbits.xenproject.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <roger@xenproject.org>)
	id 1xbxlf-00000003iNp-15g3;
	Fri, 11 Dec 2026 10:22:23 +0000
Date: Fri, 11 Dec 2026 11:22:16 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>
To: faycalbaklouti <uugzozefng@proton.me>
Cc: Jens Axboe <axboe@kernel.dk>, Jiri Kosina <jikos@kernel.org>,
	xen-devel@lists.xenproject.org, linux-block@vger.kernel.org
Subject: Re: [RFC PATCH 1/2] xen-blkback: make the halted-ring wait freezable
Message-ID: <axvO2BEsWzTcaOfb@Mac.lan>
References: <179697602708.1478284.7239849330416841768@proton.me>
 <179697602708.1478284.8174483922264450108@proton.me>
 <axu6PdEqHoXHDX8a@Mac.lan>
 <179698241464.1622666.104092949738764528@proton.me>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179698241464.1622666.104092949738764528@proton.me>

On Fri, Dec 11, 2026 at 09:47:02AM +0000, faycalbaklouti wrote:
> On Fri, Dec 11, 2026 at 09:54:21AM +0100, Roger Pau Monné wrote:
> > I got no cover letter I'm afraid.  Regardless, I don't think we can
> > take a patch without a SoB.
> 
> My mail provider keeps holding the cover letter back, sorry. Its main
> point is the one you raise: I'm an anonymous reporter and can't give a
> Signed-off-by, since the kernel needs a known identity. If the patches
> look useful to someone, please take them over under your own name.

I'm not a lawyer, but I'm afraid I don't feel comfortable taking your
patches under my name.  If someone else thinks they can to that please
go ahead.

Thanks, Roger.
