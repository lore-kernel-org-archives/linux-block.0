Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466389;
	b=s4cU9Yg2cBj+fA/AUrle6sVLqnSGAB5PCCjXzVybwskk+OZsIOZ86xNyvHE1FYpgINsi
	 5lNUUIlLoHfmwjC6SFSdB6mWZAc50N4fzYaoZcQ6nN0Q2xfUxccnkv5FQYmMBgiYLmMBj
	 xyJ7TIOMlm2TMob/8dSov1nce5fdeYxDp9jGvGc3RckJQhOANBOr0WmweKRyeTI+j1+UG
	 X4Ri2CR4DbsBrvWguOdI2e3+ycpyuM2KocVr1S5sgnqwsGjXykWKh+asfn7yIbntDXJQb
	 mNouvIEDPSPOtgXtX80XKV8tXdSOHhZNVRd+oz6mwia1Z2yveenXleuRxiyrYUbQf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466389;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z9ru6GJYvD9B/EZlJmrvS1IcGeHPS6d+Li2JAGPagas=;
	b=qJu12frvQWU9DO91udd8TeSjfWIdwTVv3/w4m98hG/6sWu/CxChHQWfW6pohhIVfV/5R
	 yKdx+XkBp05iYrdtAFKaBYM1Kq9jQ4/n9n7OCINTedu3ig/8n34osL5bC+nSyTxyT23nN
	 7lLBGODo93aVrQvIu/JorQH4RVmrqNuKJx6/U9vrGnbrP0GNeEvNn0ihHxrOXZNAXx1fi
	 qXZrrLbnaWoJK2xKZpryvBAXZnZxi6Gka+DuBEFmS+ZAXDNLxMWZ429Effz4aUcZm1j4Y
	 ZiC8foUJyuhzsm7v2cHAXmTG0N4vgMU8J+DK6BeOBbd5Ip5zrUkC8fDsVFR13KGpKEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j9oFAPyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0966B606A31F;
	Mon, 28 Dec 2026 13:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j9oFAPyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F42E1F000D9;
	Mon, 28 Dec 2026 13:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798466388;
	bh=z9ru6GJYvD9B/EZlJmrvS1IcGeHPS6d+Li2JAGPagas=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j9oFAPyGxHQp09vK2ZisT+txMV7iCF1QZVVrdtuEubS42caXmq/kqFpock8iAsRZN
	 EJcLMabZItSdL7qeh6kdfhuOqHqr/fFpKLyS6uQ+2HBnNTBkX/pbs/JNciJ/tIpETz
	 K+2rhfA9ACcMhdxjuPlGeek4w7xBQl69/4mgg6d4=
Date: Mon, 28 Dec 2026 15:00:22 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ming Lei <tom.leiming@gmail.com>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Subject: Re: [PATCH 6.12.y 00/15] ublk: backport fixes for 6.12.y
Message-ID: <2026122840-undusted-starved-bbfc@gregkh>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>

On Mon, Dec 28, 2026 at 09:53:08PM +0800, Ming Lei wrote:
> Hello,
> 
> This series backports 15 ublk fixes from mainline to 6.12.y. It is based
> on 6.12.123.

But why?  And what about newer kernels, you can't skip them.

Please always do newer stable kernels first, before older ones, so that
you do not have a regression when you move to a newer kernel release.

thanks,

greg k-h
