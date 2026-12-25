Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220840;
	b=3UhC9cL0QbqQcAGtWIg4y0HGdBBxEALFgZnzkEWnwa0ESpgaiJUuKuuifFmcRg5WDSx+
	 +lLvUnB0eHFjlvLsGGgDFvhuOXCKl3SkUCtctCtoHS57TvG8u2d2CCtSPjbBRmqhcA0ou
	 kgBS1HFfXhAAjdhhA3+soOa4md14Jb/vZSpVseDX/zeZ3ahUQt1PWPvLwCTIqhXMTFPZB
	 smjyS4cMaPczkXfxNAhXrUMQQJfdsrgVGFYWx7D+vYDvMkD5Zf4329PAgW8AzEDdooFyR
	 GKTrpOqJfYT8uu2xSluveOOA6GrPNCiZcTvcRaMHRPYIB9JaYg0g+1rqaLo/qxzU2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
	b=toTd81s2sgIm/cLQhRfzE+FekJ0ke4YMkl+n2U5NNkD3Syp5UX/LjZ5sEjaiDWk50O+U
	 uaRBKV81sYeCSTv1LgCg61cWdXZbXcMmh8OFvGlu35vTjPj5jYaU55rfP537uN0exORfp
	 hzLtmTfIRQFSJ87YPPO7KRGILuS9wexFfdkOaJl+wCzvXJcPWtjuIUvSZlswDeuw787JA
	 AObY00N04zoQ8Bg/BeBwlQIxZGrl4pHpUvSrUhxMw2tXcXX9HzI2mIgPv5nM03uiywZoe
	 Pmx1RDdm64yyj46n5r0ulFMfimKFlYpoJLT5WKhdXseKlQhTEqkJGCDWyXU66MmgvSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=gAi6lyBm;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B714D606A329
	for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 17:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B714D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=gAi6lyBm
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so19315935e9.1
        for <linux-block@vger.kernel.org>; Fri, 25 Dec 2026 09:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220838; x=1798825638; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
        b=gAi6lyBm7nQjHaURjH/TyfE3E98KlS3JjfT3VF3ypSH+tkArDVMeG5G6HUGjESBLA4
         6cUvQ9fcN/HuslwdG+0xViTEixceVmDvQfXJXJTHacD2/wAur/MaQ5/3XIHGzcMveOoe
         P4kKIdcqGAFbKKSNS7vpvxpEOiDyJUgvhmgDYe8jrYXUTG1NVBkLk+/VPXhbNzbWAwkU
         HdpX9xiyGkz/uXj8065719q5zaAMGTegY6hcMouNTCdWC/lhPODZ+vtr+m/Sv8aUQrWX
         A1TePT73yz5DEaJXMqotw7OpEJ3jpmt95GnvzRVXYPeyKLQQ1Scvrypoc4bhM/zf66rx
         OLHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220838; x=1798825638;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
        b=nTKkWaFOeXeZaxON+l3ZMKLLXrpOdqOgFADyazQAPbIhilumo+/ir31LAdwwHtSk63
         QX5jzbnSZTm08MJ6lhOfwsxnArQ2Ck7El4cMXTKcURUSvlXqQI4JfuZf+Hjh/NqXfSyZ
         /Udsd73ZfJ2tbgo/LN0rVFfd21JO3wCC0k90aYJTpzNNkVVrLEfNBAkdPUK49mY8JkW0
         lcnTouTsATS5qmMy6zFFaofFG3qyMHweBaUKckUOb/RCXdTqOnFLHl9m2Qf2pCc1ddIw
         eZm+Mn55pIU7P+MpmXHtT0XSWlgIkaRo+PD+kd9s6CWAFq41yeRViUK1ymbJAHMNoTeh
         g62A==
X-Gm-Message-State: AB4q+uEL0Mvx51Vl+BUcLm7q4zlLdqPWHX3x8jOMkGAJV9czCJVhPIEK
	TxwY4kQ7Ig53sKcM7kAfqXnvO7N+LdhAMV+84vmvkTeiKbwNDJ/4MIs3x5hcAbZZb9w=
X-Gm-Gg: AZFdTZdIo85r45Qs9J1W3z6fwL6mxc9/fgQuDnvk6wPZ/SDJqMAvuF7wwqj0In6KTne
	xHVJ7sdloeikMVjO/nJJw8K+9ABQdmoINiUBOsd5NeFNV7fRDDosnW53AeSc1XaT5pGxBX7gGIa
	CmG7dSm/9Ptmb+VBXJquaHahfdF98l7KQsez5B270INyIsyq40/x6tCLU5C1ysnJeKG7aKHJDfI
	Z/FRTreo2xSFHKGj/9lXInW3vLhdF3FpuUH0qCOIWzkus20LzlvUj6AXN6c6iXacAOrS4zmapaP
	IgzKwFYJTlt3v3duFPN4HKUu8sSiiYsDMw+gUv4qZX6ApGMzp06sO8f7TOrnaFz+XZ4bLvUtds9
	kpBIJxccMqJCOYlMtgWAlLtIE3oHLlIO5rQDA+UnvAOiKKXxR2laC096FOXZ3Y8Em5vUQeTDvFH
	e5tkBhfKoLZmuI9tkB8BYE3jnBQ5oT5yvbVACcQGkz9v/C9VT5BDxs4Ki5BaLGMe0KNpA5G+42Y
	XqtdjLpUYrh+v9WaoJbqnvx0wMLCwP3rl8yzajBYyEwm6DwLQFAO0aoyig31Oz/PjY6r5ZPBI76
	HOYxoNfCOo7SEEvZ9elvtunlO3ie0FY4Ef+epTWnIZbWsm7oY8wCP53tBigBRpKTl0+LVcWQNvH
	0hnedCmUxMh6nAq4ofFIUpg==
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr191816265e9.20.1798220838170;
        Fri, 25 Dec 2026 09:47:18 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm455484485e9.15.2026.12.25.09.47.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:17 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:16 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 6/9] dm btree: add dm_btree_find_next_absent()
Message-ID: <c4f304160af5abde15e15b9fa3d76340da8c0e57.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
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
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

dm-thin needs the first unmapped block at or after a given block to
answer SEEK_HOLE. With dm_btree_lookup_next() that takes one lookup per
mapped block, so a long mapped range costs one btree descent per block.

Add dm_btree_find_next_absent(). It descends to the leaf that holds the
start key and walks the run of consecutive keys from there, leaf by leaf.
An internal node's key is at most the lowest key of its child, so the
walk continues into the next child only if the run reaches that key. The
caller passes an end key, so it can bound the time it holds its lock.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/persistent-data/dm-btree.c | 70 +++++++++++++++++++++++++++
 drivers/md/persistent-data/dm-btree.h |  7 +++
 2 files changed, 77 insertions(+)

diff --git a/drivers/md/persistent-data/dm-btree.c b/drivers/md/persistent-data/dm-btree.c
index abfbbab8c7c6..e160707f4d26 100644
--- a/drivers/md/persistent-data/dm-btree.c
+++ b/drivers/md/persistent-data/dm-btree.c
@@ -498,6 +498,76 @@ int dm_btree_lookup_next(struct dm_btree_info *info, dm_block_t root,
 }
 EXPORT_SYMBOL_GPL(dm_btree_lookup_next);
 
+static int find_next_absent_single(struct dm_btree_info *info, dm_block_t root,
+				   uint64_t key, uint64_t end, uint64_t *rkey)
+{
+	struct dm_block *node;
+	struct btree_node *n;
+	uint32_t nr_entries;
+	int r, i;
+
+	r = bn_read_lock(info, root, &node);
+	if (r)
+		return r;
+
+	n = dm_block_data(node);
+	nr_entries = le32_to_cpu(n->header.nr_entries);
+	i = lower_bound(n, key);
+
+	if (le32_to_cpu(n->header.flags) & INTERNAL_NODE) {
+		/* keys[i] is at most the lowest key in child i */
+		for (i = max(i, 0); i < nr_entries; i++) {
+			r = find_next_absent_single(info, value64(n, i), key,
+						    end, &key);
+			if (r || key >= end || i + 1 == nr_entries ||
+			    key < le64_to_cpu(n->keys[i + 1]))
+				break;
+		}
+	} else if (i >= 0 && le64_to_cpu(n->keys[i]) == key) {
+		while (i + 1 < nr_entries &&
+		       le64_to_cpu(n->keys[i + 1]) == key + 1) {
+			i++;
+			key++;
+		}
+		key++;
+	}
+
+	*rkey = key;
+	dm_tm_unlock(info->tm, node);
+	return r;
+}
+
+int dm_btree_find_next_absent(struct dm_btree_info *info, dm_block_t root,
+			      uint64_t *keys, uint64_t end, uint64_t *rkey)
+{
+	unsigned int level;
+	int r = 0;
+	__le64 internal_value_le;
+	struct ro_spine spine;
+
+	init_ro_spine(&spine, info);
+	for (level = 0; level < info->levels - 1u; level++) {
+		r = btree_lookup_raw(&spine, root, keys[level],
+				     lower_bound, rkey,
+				     &internal_value_le, sizeof(uint64_t));
+		if (r == -ENODATA || (!r && *rkey != keys[level])) {
+			*rkey = keys[info->levels - 1];
+			r = 0;
+			goto out;
+		}
+		if (r)
+			goto out;
+
+		root = le64_to_cpu(internal_value_le);
+	}
+
+	r = find_next_absent_single(info, root, keys[level], end, rkey);
+out:
+	exit_ro_spine(&spine);
+	return r;
+}
+EXPORT_SYMBOL_GPL(dm_btree_find_next_absent);
+
 /*----------------------------------------------------------------*/
 
 /*
diff --git a/drivers/md/persistent-data/dm-btree.h b/drivers/md/persistent-data/dm-btree.h
index 1b92acd7823d..fe487edb194b 100644
--- a/drivers/md/persistent-data/dm-btree.h
+++ b/drivers/md/persistent-data/dm-btree.h
@@ -117,6 +117,13 @@ int dm_btree_lookup(struct dm_btree_info *info, dm_block_t root,
 int dm_btree_lookup_next(struct dm_btree_info *info, dm_block_t root,
 			 uint64_t *keys, uint64_t *rkey, void *value_le);
 
+/*
+ * Finds the first bottom level key >= the given one that is not in the
+ * btree.  Stops at @end, so *rkey may be @end even if that key is present.
+ */
+int dm_btree_find_next_absent(struct dm_btree_info *info, dm_block_t root,
+			      uint64_t *keys, uint64_t end, uint64_t *rkey);
+
 /*
  * Insertion (or overwrite an existing value).  O(ln(n))
  */
-- 
2.53.0

