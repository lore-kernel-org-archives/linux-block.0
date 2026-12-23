Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798001505;
	b=W0wFlfio48ddjdNbyAso5VALhRWd0edFrVys82xc3VtkALyUFb1kd+QA5QOmw04iP1sV
	 pX/FRTyGL1eH6VW8RpQdHMDPR8cS8ehchExYyLgmkjmxtpyw0+EjVY6VzRDi8Hmx1xqKV
	 KiT6ju6NV/uMClIlmyjy5GujfViluqf/voy4eXQNASuQluZzEPd8tdZ547RdgzfTGvk46
	 7dTGqzOHuBbzcIAdZ7nVA7Bji1juWtJRIZ/9Fma1Fq9JM6RSt6TYeUlLgeseh01JzxbjF
	 NsG5HIomodbyoZFIHp40JAKTCriYij6iQxqwCab2T2PcV7eqIjsl5Pwv8uaLHNiIzXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798001505;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=K6O1kpwCwg0Z5jqbsOYQGPPuEtyMJXeGPNr/MCquCUk=;
	b=MpdcSSQk6EI1597PoapM1jieMjhb52MB+NwAs2jPk6eiJGZBl8JtQFh+YzgBNHAnwMdF
	 5B3Ul4lsIXgDaVIes/MMlL+fQ3G7SVjBp8j8qHEkbGpWBKbLKDooU3iLb304ZBkWaSotW
	 2S/8Gk5mUShScL8Da6hh+Aock5VB8vS67XLIt2RoV5VkQIs0LULyXr9MV0FwUsNrfotLx
	 seET40OoQ2FgVZtMZbzdGJbFLT+tJYESes9XwwE2pVrAk7jMZ0Ou/08vCYSzZz5/H2bku
	 GYZw+m4yfWoJT/NbWQQTx6U9AHTIxdzu6y/3z2w4BdJXLZG3SlhDCJgw7pj+hsJcFtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=laveeshbansal.com;
	spf=pass smtp.mailfrom=laveeshbansal.com;
	dkim=pass header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=bd+9Hthc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.15
Received: from sender6-op-o15.zoho.com (sender6-op-o15.zoho.com [165.173.180.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DA7606A31A;
	Wed, 23 Dec 2026 04:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47DA7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=laveeshbansal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=laveeshbansal.com header.i=@laveeshbansal.com header.a=rsa-sha256 header.s=zoho header.b=bd+9Hthc
ARC-Seal: i=1; a=rsa-sha256; t=1798001503; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Vr9btZgKI9XsxpnvfKt33NiPJ+SVk4FGmqtr/WQS3OQu5D3r21AKrh5v6BbnNC7XnsptiXOnjOlodzg3ippZMmyVs9gWgkaS8uvBnHwkLGF58b6HaKXfeP+wt5geZdHfNhihL06J2Yj5NXCrD8cKtxmx8lM9gGVV2H2XhadGe38=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798001503; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=K6O1kpwCwg0Z5jqbsOYQGPPuEtyMJXeGPNr/MCquCUk=; 
	b=JYK2wkZr5TzJHx43a+gZRnI5oLBadgsO04TJshuHV7e5FXy1o2FFAF/pwMuNowgfiuVq+ZJHa72Uh2PW6g3PVl5m9snbl9AWkl2GXZ/sr4l0mIAwl2qxZo0uGe0rn3lBiGNYCCqIjfJKZv+U70LSkuwveuB6yY5wrqilGBE7+oc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=laveeshbansal.com;
	spf=pass  smtp.mailfrom=laveeshb@laveeshbansal.com;
	dmarc=pass header.from=<laveeshb@laveeshbansal.com>
DKIM-Signature: a=rsa-sha256; b=bd+9HthcBpzG8EKEVBaKR1EWK8jop6QzRxEFOzEvsMJehCKQYlRpjUJC0Wg5WdqoZiMcRPSNNHULFgqj5HQnlMffCI/yEU/gz2Xl62NTMXrfHXJooWIRcI9U1c/2iVaYkzJ79zPXBrfZu0sIFiWsVb8V2G1ef5vmguvrKwG6Kw0=; c=relaxed/relaxed; s=zoho; d=laveeshbansal.com; v=1; bh=K6O1kpwCwg0Z5jqbsOYQGPPuEtyMJXeGPNr/MCquCUk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179800150134756.0087562126605;
	Tue, 22 Dec 2026 20:51:41 -0800 (PST)
From: Laveesh Bansal <laveeshb@laveeshbansal.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	linux-block@vger.kernel.org
Subject: Re: blk-crypto-fallback: use the AES-XTS library
Date: Tue, 22 Dec 2026 20:51:36 -0800
Message-ID: <20261223045136.50969-1-laveeshb@laveeshbansal.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261223044721.GC5662@sol>
References: <20261215150315.17138-1-laveeshb@laveeshbansal.com> <20261215191736.GA3183571@google.com> <20261223043956.50558-1-laveeshb@laveeshbansal.com> <20261223044721.GC5662@sol>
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

On Tue, Dec 22, 2026 at 08:47:21PM -0800, Eric Biggers wrote:
> I'm already working on it.  Also it doesn't really make sense to do
> arm64 AES-XTS by itself.

Thanks for the quick response, Eric. I have been looking for areas to work
on in crypto. I was wondering if you can point me to some things you may
be tracking in the backlog that I can pick up.

Thanks
Laveesh
