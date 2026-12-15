Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347008;
	b=gjxX7RpPbcAMx/Eb//Yh2NUbtp/4cLeFUfoytV51MI6FK3QQc9yyuoutcOIwPyAu5+UD
	 A/iPEmVms4lBtlT/X+u9OhyxIzrhSyBhPF9+b00FYMw3wTVT/Qiti/eLM0pTUPP30EZ2r
	 9Uk+E1Xe4lh1g05ca+aOo8EDb8qpSTyh7Lzx8o+s41ybgUcbrrYjYWdOJBMKP2i+FYtRp
	 e4BQO2MdmpGxB/GDFtWJmOiCASWA8O9J0iI8y0vWsHutXEwM/PbsFLNDEh6LOYTAkpuRf
	 08rFWwamNK4wUrfG249wdxbEpXu70Tba+ff2l8UpOPLuKYHo139Q8iQrOz9U5fChfeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347008;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=eGsICzjpS4XJWyr+yEvFmBhYyc8jP9l+VvXFZ2MlQ24=;
	b=Xrro64MQbGyBprWcqsZ85cunp9ihLXGV5IfcbjhvYXNUwcN624OjVBxrInD5Mq6a50ol
	 itc8hyTbmjsVqew+M+3r74znO1viWQOEs+jPfG4YXm3Rhk1fN1l68dkz1xLwuDk22WMG+
	 cJtvUQ/cCoEYEsMswXeJBLK52Pt+xThDiwc/YkaUOFdRrbSnblb3d0eI6eOntnptN4RZi
	 Ds6fuPoHFEqj312tgGzC+6wjIxHSwhIh0jspOgvAlYTRW+ITTFQHVMdht1gWQ0yW5I/t0
	 AXnCvGZLExMMiTXDvZy3QKGgjX0jjnbg6iR7fTKm3Y7pTfWQEDWmIY0KfUbUv015fcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=P9abW9xW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C2D606A31F;
	Tue, 15 Dec 2026 15:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=P9abW9xW
ARC-Seal: i=1; a=rsa-sha256; t=1797347002; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=DAIr1H9/noopBY1mr6GonyQ3hmEDZyhu0suc6eTN9WwMAtvQ+jeNaaDGhS4l1TdAajwZVXSHrWuHWUbffH44zDlU4BTbe73AC+IkmxzKqoPuGt/DkyR7C/mTfQoeDvYeBTdbrXw4snWk5IEiLe3XNn/CxYn5T+GEKVqxrViT+Zc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797347002; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=eGsICzjpS4XJWyr+yEvFmBhYyc8jP9l+VvXFZ2MlQ24=; 
	b=Jl5x+BXt8wkIjhrULz2hVtuCr3qyHBdbCy3g/6RexFFjj0DK83l+sZYMHILsPCISSAyqTakWeHWEeVBxGe/iVPooklMNYDUomTZMX7N2Us5nXTDbPyATtvI55vP6ehywbWiPrc70bBWFUCjiD+SsOXLCdVgF9Vok7BeqERXdNSI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=P9abW9xWZ76/zKUdeUV2wyce9RySjNuRMy221A4AJwPAzluhyF2NZBCp5tkacrnCcnKyzIqLeadWHiVmWO8o8aV11B+Q/a7dIcMGb+bfQaCbVR91QY7IYOyz2Oi4IkJiiL+hdwRyO6EEcggnzHZp73eKX7YY7/Zkxw3xth1VZ84=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=eGsICzjpS4XJWyr+yEvFmBhYyc8jP9l+VvXFZ2MlQ24=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797346999520933.5234204182052;
	Tue, 15 Dec 2026 07:03:19 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	linux-block@vger.kernel.org
Subject: blk-crypto-fallback: use the AES-XTS library
Date: Tue, 15 Dec 2026 07:03:15 -0800
Message-ID: <20261215150315.17138-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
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
X-ZohoMailClient: External

Hi Eric

You had mentioned this in the following patch:
https://lore.kernel.org/all/20260715221153.246410-6-ebiggers@kernel.org/

> I'm also planning to use this directly in fscrypt and
> blk-crypto-fallback.

I wanted to check if you are still planning to work on it.
If not, I would like to do it.

Thanks
Laveesh
