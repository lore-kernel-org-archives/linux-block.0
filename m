Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397254;
	b=xPJLsEtKRm/UjKXlQFrc7rtw4Mvhm9YkYE2W8AnLng+MJe3RmfNllGILt1oWNolcDbCx
	 e+GyZ9wSf52gMYQG5ZI14/vZqRE3yDQeR0FtdDILNNEedPfsHqa2CJN49Tpm7L59iTwQL
	 zlSPt8qcSC9SDNo+pmDRkJ86TOqMQe8CxEuMyzuEpB2DhkXdihXVhZR5DAe+QoChNy2QR
	 t/SyCKN9iwuudLO7rjBuLsTJBgxL4ernVOCXeZHaoHL5wjgAsGQHrhyz3QGZauABsAKCs
	 OTguEXZNA5avJk58tb1PHHOh5zu0woO+hADBaAhHP4MWqLCmbO0eEFisykx9jhwquHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
	b=vVqpLvb/2UuiILutxcNp9E4NpFQRBGdQGBvDeqCNlOdTRQkuwnOZzG16tR4L0Sw4CQ+B
	 FTVXYJ91udKNYt5DzqfG2HQMi/nWxz/xGCFA0P5j2sXXU6p+xDUpMtFYyd3CsyzW4S9Qd
	 U6qlhtJ4NjPNa6gh1ztaoFHQOtTOfqZqg2wSvQK7EVdBI09rx1kUTvJJMMPTtNx0kmpZO
	 WxNIofB3PrwnQ5zMMjwRVfNqS1NjXayoVf2fngXV6Ergb91Jyl/1WezJuK+ix2kvqgFe9
	 HFzi0/uEIOSLPpDWuGjNnJHO03iStB4IT7VLQIsEjW7OVZwUenRPm9GkzyBzZ/u4Y1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gEoFIQ+;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB583606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 05:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB583606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0gEoFIQ+
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86611ce2fabso765295a34.0
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 21:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397253; x=1798002053; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
        b=0gEoFIQ++wFRlnTg2BEC3yy+X6+P26wiKgvecvARdVpvhEtf5vpZo3ugzjC/5ipeVT
         caN5uhpTGs/rzX94N/PtEQYLzcnqIDqR/DoNB1OP4U4VQVEGtFH4HBacxbNnbFduq/KH
         JpIsp2UP3sfZc1iCR6a/neQkibQueyqRCvbSH7q3PwxtirQ+yviWrNSjIsE/0MPKKJ4Z
         Krdf+2EYjicg+X7k2ms88SKEP5gJ88rZ5+Fqy2LNCaRv2HTrYSFQyeb05vyTrvOXg6x4
         DJ8lerIZrnCVew6LfbefEl9KCFJP1J+fyMBx8lc0uemRM0VZ/T0e4KrqVwQuU9a8k6m4
         qTzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397253; x=1798002053;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k4HZjRyodAGEJHw+SVCysK0H/u3N9CeYy2o2o+N64JE=;
        b=O1o063H+o5MID8dsuaZvghbiF3sg3CJ/S6yR3JWodUhYrOF+PVIi3S29KGBANvBcJm
         zF4wQzkqU8BK/KYs2ktxi46Dmbebvsk056XQEPdcok0Gho75Ix2NQAtU3itCaXnTXfYK
         lJcBwwnV1W3yzgLCkUqAmgUB0G4QOTYnpNMi7H8xf7FIFZdUvbRH0g/85X5fDdABV/h9
         FhtvtSl3T8kuaAQ0xeJ4lcolCgKDQ2Krq5sAVMnpgCIAW97LZkMBhgPO4tXkWneXbvCR
         adbhzoWm2ujztSZfu2BnYQATnKKRvVSqf29ZVraMugUZSGpx0d4PYn6452XIS7nUJpmV
         gFHQ==
X-Forwarded-Encrypted: i=1; AL+hErEQ3W6kcFYFJOC9RZbLcgLIKriwqXk4vvhlT3VtYCOJ2ds1+X8+oTEkri2s9gY1dLYCSNGyojVu7FdctA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcGL+uuJp//IFxbWKFSKk5t2qHtZ/Z925ulh6SaW9gSyhhe6MK
	RYx8I/NU7xvWheB6zofDdJU8n4DSTWGThHXji98P8nW6tEjq8eYI9Uq6
X-Gm-Gg: AZFdTZeLZQH+rnlWHVHtNy5r7rE1O82I8qlukkoQSdgTHbCR6VuoeLckJSl27unn2Bn
	8XmlwXeJDjj/zMoyWjESbC/HIOfnGPTxLdB+fv+Ii+MtvRNeeKqcQfc+MFHS2//WfzJ51jyvlN0
	+OoUCh1vwuF1DlCPluwM7d0pO8Xe+rTply/UVBg3lOdiG3iromAPzbSrYftmRFj+px3yv/0eTV8
	ssUeHbzRsWc0RocVdrsBZUOL6Hnn5qenuyyXHdn4TUC9PEPsmMzCbUga2QcPw2DtObCGaZUMHbg
	YKwc5Aou31n8viTYXvjd/RPdJqSv8erhjFC/4mtsZs64y64NrSLx7vBWUtA79ZML0aP+Ox4m1Iu
	KSntZlLFGT+pYsJSoZtCrb+Kon76CrXfoV/NtNqouYne2cdyVn3qHMaWHolI4bD9hR9ZKF7SwN8
	smlcvr34fwOfK9V2I4Eh4MJVuERltEh/F9FmnohaqzD+XA6DqqMQCnSQv8IfL0kN8xEHBhlPTnv
	L4mYsk8bMiZGQ1IvENcu2Cmg6AF/AcibbZQX6E4oyceYpd6eRbWdCn+MQcjBlJPQ2NfAGKWAi+c
	+OPmdOh7XVmPNqa6KxMsWASHvkvPcdDYKSeDnAI1CLJ2f+2/flmAdV5WF/JePm5if9b7i3lePfV
	2Zaw7QZ5rh5dULj+wpN4PT8lAQPgEgu2NbfOcCtusebtGn3pfVTiqiq+kkOO1jQ7qfj0rjhVrLq
	3J0l8TQedyFACJGDTiECN3xXou7Il8FACxcYMF
X-Received: by 2002:a05:6830:3483:b0:866:146c:ff85 with SMTP id 46e09a7af769-8661cf85450mr801942a34.25.1797397252831;
        Tue, 15 Dec 2026 21:00:52 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e0fadsm4405286a34.22.2026.12.15.21.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:52 -0800 (PST)
Date: Wed, 16 Dec 2026 06:00:45 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: =?iso-8859-1?Q?Fr=E9d=E9ric?= Nass <frederic.nass@clyso.com>
Cc: Jens Axboe <axboe@kernel.dk>, "Darrick J. Wong" <djwong@kernel.org>,
	linux-block@vger.kernel.org, regressions@lists.linux.dev,
	stable@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Tal Zussman <tz2294@columbia.edu>,
	Ilya Dryomov <idryomov@gmail.com>, ceph-devel@vger.kernel.org,
	=?iso-8859-1?Q?Th=E9ophile?= Bastian <contact@tobast.fr>
Subject: Re: [REGRESSION] block: lseek()+read() on one block device is
 serialized across processes since c0e473a0d226
Message-ID: <ayIa_Vy0kAsRujRX@fedora-laptop>
References: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>

Hi Frédéric,

On Tue, Dec 15, 2026 at 11:40:08AM +0100, Frédéric Nass wrote:
> The lock looks like a leftover from the time block_llseek() open coded
> the f_pos update under i_mutex (before v3.11).

Yes, 5d48f3a2de56 ("block_dev: switch to fixed_size_llseek()") kept the
mutex when it removed the open coded update. I can reproduce the
regression on v7.4-rc6, and your diff fixes it.

The lock is not needed:

- the bdev inode size is written under bd_size_lock, and
  blkdev_read_iter() already reads it without i_rwsem
- generic_file_llseek_size() takes f_lock for SEEK_CUR, because bdev
  files have no FMODE_ATOMIC_POS
- llseek touches nothing that set_blocksize() changes

generic_file_llseek(), ext4, xfs and btrfs take no inode lock for
SEEK_SET/SEEK_CUR/SEEK_END either, and neither do the other
fixed_size_llseek() callers.

Please send it as a formal patch, following
Documentation/process/submitting-patches.rst:

- use git send-email or b4: the diff in this mail has its tabs replaced
  by spaces and does not apply
- add your Signed-off-by, Fixes: c0e473a0d226, Cc: stable, and
  Reported-by: for Théophile
- Cc Darrick and Christoph

With that:

Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Thanks,
Ming

