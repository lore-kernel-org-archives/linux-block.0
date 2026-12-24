Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083694;
	b=jpDt2BbK3DtBcAqqmONPFyGvdlalqt98AtbiaEC8APXcovPdAXhSkGJ9Bv8aUuiTDzA5
	 RSXF0FVFs0wzs5tXvJuVoK0eF6stjlO5OmgUOE5E6cOYOJn9RSxd/ZZUrWQQZVLORAzzF
	 BNgAfUjLc9p8PEis1DkCyo+ZtOpFyp4tnjlpTIQjg1MqtnVldfnVkjnOenYi3WdJR5PXq
	 hLktKa5Tcc5yYTyxrWxo04PkxJ1ZC1yU6Jf9muvS+OXyAo/SWIdZfGAhTJ0dNI2J314x9
	 cHHkNy39uav9hiapHhaZKoINchaHK3HqA7rPoUkpziRXJkTVUySOO9LCc+bhOkYE1rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RbMXLm3fM2e/3wEkkSEQU1NCcd7QY0D8nBw8lZMVSbM=;
	b=0XTfBqF0G0Wb+pkNNPtZoM/SIdIQkdtgLQZO42uIvQl2jCGX9GyMwMo0aI7ynJapcAnq
	 HjJytpNiAOh0WFaS5GUE7EzXOs6JmqVl16jNk+ZDHpBWcFhE6RBCeXZZuLhuVYjEImUiw
	 iA/U2Vc9gFQChABCmyQ3E773IQt/6voVcuTHq8Yj+2QEHFt5HUDzv+nlA6607BqhgE8zt
	 /hjK1YPG2BQHQ/LX3JG+o7jPtn/PafDBnrytf317biTMqybhikvRtyn+fwc5JvdKh82hS
	 hMPpG1IIxi0dN8ovqCx5NDaTj1vd6k0IDvQYKaW8ZqX5j2AwZ4XdkgiZFQnsZh29CRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=das7EYTl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B1DA606A333;
	Thu, 24 Dec 2026 03:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=das7EYTl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51AA61F000DA;
	Thu, 24 Dec 2026 03:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083694;
	bh=RbMXLm3fM2e/3wEkkSEQU1NCcd7QY0D8nBw8lZMVSbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=das7EYTlSP8aWfqMOlhGesC50fIQuPrZqkPvugwcEJjyClqfhNwgf9fj13e7oYfO/
	 wie7dJyO2kExeSlZEb9S8fqAzRz5J3YUVoCeJq6ehX7j4aGgTdR6xNTSjSmQTtcLmz
	 fjIhrU60Pt0VREfCjZWwVBL6vrLfU7YTcv0rTpkR81IsxJmw/VJeDq+6ABuZDD5Zcu
	 TYzuRdJiKl2KRqPpwx533htzLtBn+daJUvAxX7zTWMV7TXB7/FvAOSzrgRptVD8UE9
	 WT08atM/t/7W/1I0RHnfen9KdViMnWhdivmQ969uYyG2nkMTs29PjP1WCsYvNa2hqC
	 yx1G+/R9PzsEQ==
From: Sasha Levin <sashal@kernel.org>
To: Ng Tian Xun <luckilystar08@gmail.com>,
	=?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Nass?= <frederic.nass@clyso.com>,
	Ming Lei <tom.leiming@gmail.com>
Cc: Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-block@vger.kernel.org,
	regressions@lists.linux.dev,
	=?UTF-8?q?Th=C3=A9ophile=20Bastian?= <contact@tobast.fr>,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] block: lseek()+read() on one block device is serialized across processes since c0e473a0d226
Date: Wed, 23 Dec 2026 22:41:23 -0500
Message-ID: <2026-12-23-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179749028162.97412.6182481918615916230@gmail.com>
References: <179749028162.97412.6182481918615916230@gmail.com>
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

On Thu, Dec 17, 2026 at 06:51:21AM +0000, Ng Tian Xun wrote:
> I reproduced this on x86-64 and arm64 and confirmed that Frédéric's
> change restores parallel buffered reads.

The fix is in mainline now as "block: don't take i_rwsem in
blkdev_llseek()". Queued for 7.4, 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.

-- 
Thanks,
Sasha
