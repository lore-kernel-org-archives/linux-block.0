Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797750905;
	b=Qnccu1WV0jELSw6PBT39FWtx9mNnGn5XWy+fdqGT1Q5V+voqwvweyKgD6TMFLqZ4OHJ1
	 7q1T1Cv31IwvLwbw67RzlUW3Rb6k0/gVXUDJquhTHvjk9mTc7h+9Im6aIUJEUE7PdUKKf
	 NAGfvgWxFA1AMmdw8d2ZkXKhMDWqmug86GSCOKfyH9CzrAeTdY7MUw1gVz1WX3DaCS14w
	 3kwnm2RipJLDz1GoPzcFTnnomZ6PgOn4rHVyykKBzmG0p/IpfiZcMf//fN4UkUHcLWeAG
	 M3hsBNm30ys5XaioKHB5DvjF5ZFic7xM67kUOdElVwnokK23eFWhptzc+N9/U36xDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797750905;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=bLjd4lQ/HpaCc9RzGKoAN1ttjr3Q4BR53ssOIPb+DfQ=;
	b=UQW7DYXR3z7xsI3f5LQkRnqR14uHasO+wgRv1441GDYRwKiL0/5WYDv/S+P8LeZtAQYU
	 8rTSjMDMJjHRw7R+2CpXo6/KQoBgxRIKclGveKpIQkQYzYJQ9YopQ/Ky0v48m8nNENb7w
	 igIR3ER/sgO3xK3C1Lq9Nvb7JFiKTxfEr7JVag4qOaUr+RRWabqhTnc6DHMulmDcVVjJc
	 k5FeJB5nNwqGpvIL5qKHsO0g9+v0GIBifOUsYYBO9Kmjd5wxpFxvtsaUfJ46fFKWyqawJ
	 AhYqWPq+KryaA2cxdc+C+wkwLtURu8reEa3GiYxED96RNwQM+gAe8zUW0LosDoMIubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M9e0YTsz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0DC606A334;
	Sun, 20 Dec 2026 07:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M9e0YTsz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49EA81F000DD;
	Sun, 20 Dec 2026 07:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797750904;
	bh=bLjd4lQ/HpaCc9RzGKoAN1ttjr3Q4BR53ssOIPb+DfQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M9e0YTszsSYmQw7DKflv2hXWoK3fyjanwX0E1MVxo4GKgnjy7QwZidRFsUOXadcfY
	 ImqJNUQ59CvtU1em8wjjQSGPN5/cGagfIB/4MPpR/bXLtFL3WcD2dXxhdboS49Ry10
	 9HyBR9QJxuQDUMqmxGfkJ0qMSSBBJ2V4DrriPUIs=
Date: Sun, 20 Dec 2026 08:12:21 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Li Zao <l1za0.sec@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, cachen@purestorage.com,
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
Message-ID: <2026122053-private-poet-f2e4@gregkh>
References: <20261219132150.2175111-1-l1za0.sec@gmail.com>
 <2026121928-frying-sway-3d84@gregkh>
 <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk>
 <CAAwbnpeo0e6yGw5jtSDh_KyEosek=jUTx7+YERaVNmfE2QrLNw@mail.gmail.com>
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
In-Reply-To: <CAAwbnpeo0e6yGw5jtSDh_KyEosek=jUTx7+YERaVNmfE2QrLNw@mail.gmail.com>

On Sun, Dec 20, 2026 at 09:45:20AM +0800, Li Zao wrote:
> On Sat, Dec 19, 2026 at 9:38 PM Jens Axboe <axboe@kernel.dk> wrote:
> >
> > On 12/19/26 6:30 AM, Greg KH wrote:
> > > On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote:
> > >> From: Haocheng Yu <l1za0.sec@gmail.com>
> > >>
> > >> The integrity scatterlist mapper traverses all bios in the request.
> > >> Counting only the first bio underestimates the required entries and can
> > >> trigger the segment-count assertion. Sum each bio against the lower
> > >> queue limits and check the full count before storing it.
> > >>
> > >> This issue was identified by a tool developed by our research group,
> > >> which combines static analysis with LLM-based analysis to identify
> > >> potential bugs in the Linux kernel.
> > >>
> > >> The issue was identified through analysis only and has not been
> > >> triggered or reproduced at runtime. The described failure scenario
> > >> and impact are theoretical; we have no observed runtime symptoms or
> > >> corresponding kernel logs to report.
> > >
> > > You have done this for a LOT of patches right now.  Please slow down,
> > > reproduce the issue with a real test, and then consider sending the
> > > patch.  Otherwise maintainers are just going to delete all of these as
> > > you are are just throwing them at us with no feedback at all.
> >
> > This patch is also garbage, so yes very close to just blocking this
> > sender.
> >
> > --
> > Jens Axboe
> >
> 
> Sorry for the noise. We will make sure to carefully verify the issues and
> reproduce them with a working PoC before submitting patches in the future.

Please reply to all of your existing patches and ask for them to not be
applied until you can properly verify them and resend them.

thanks,

greg k-h
