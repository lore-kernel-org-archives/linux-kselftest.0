Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338316;
	b=dGU9HaoeCdDwXmdeLpP5wxrfI/jGHTQlU8Sf1La8uN0WqaE28AUSNunMT33Z1FaYgmVy
	 JppIdA7SIGEO99HSP3CsKKQJne+Pf+OrGdgR5yN8m6ouc/XN2TvQrpH19tHfafz6MeTB1
	 7tWa1Tl7yAAT/PtptaOSuIQbdkGuE+TqALEscgVUdI3GRCOUBLno3lOILZGh6BPpSF4g8
	 AHK5yGaWup56wj7kCide7mV/1I4cMoXce0lNA5sT7RvBvHDsViNo7CYNdOzjjNGghAho9
	 gD9ptvRnngNrc7dsALwE09uCljTHC9DgV5mrjg10s+SaNUGa1vDwfuei8ghUbqfRVXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338316;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VXv/kFN7ww2SGJibuEfvKDPoQ0KxzjqZmgSknl4EgjU=;
	b=is72KuJtq7aebSsBd0ixkQhKkrw6x2VsDS+5UKVfO4EwKTFK1ujV0sAxAseXBN+PBo1r
	 axLMFOffNB1CE+HzNkYGSNao59eLOS8u2hEI67wta4vC8nefbZ72SyEVe3ub5HOR1iHfW
	 V+GA2d9scJd8amzkDRxAjru/DvLCysMHuum9XxHDCkoxsNmA6M2/awXPJGx+ZM0FkF/Ca
	 xppvwGj5AjmDaDYnfEdmtcKYmHCtlG8+zO2xCHLYlIEfJuqSsNbW814zaQ9IH5UN4aCIz
	 SAJNZTkooad06Kt6N8NS3aRZ5OMfcQkDqWUa8MItPwaLUVnvqFd85yAUUNlqm7zSBRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bsbernd.com;
	spf=pass smtp.mailfrom=bsbernd.com;
	dkim=pass header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=MpiT+ezO;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YWp5rmku;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FBC606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 22:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FBC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bsbernd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bsbernd.com header.i=@bsbernd.com header.a=rsa-sha256 header.s=fm2 header.b=MpiT+ezO;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YWp5rmku
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6BD3D140009E
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 17:51:54 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 03 Dec 2026 17:51:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bsbernd.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796338314;
	 x=1796424714; bh=VXv/kFN7ww2SGJibuEfvKDPoQ0KxzjqZmgSknl4EgjU=; b=
	MpiT+ezO95h/wxxOE8TL3PapqSCjgrxB40qsQnJYxIvSjvRZ6RITQLmW2OWRp6f2
	7TKbM/EAUA2iLTVrhfB417YTNUeJgVxn8/j4j57OxlyJ2tyCENAE0IT1tGk2LQMS
	w/Dpk230lEmP9n0zWpGZC3kWYxGhymHwEZ9JpkUv6UNLYS2j4VND7LpFQlrNTa/I
	HmGU6rU+9MEfLq/gxcf/YzC9ZJ5aCAfiFfd9Pa5x8nnEYeWoJ0js4ayfDyymk8CI
	8OCqDqjJsq2ow6n1O+5pTPgKfuaKLuAVpzatuy+WjaevI8FJlVY896D+tyiikcCx
	Hi4KepX8kKe/wShAzOxAgg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796338314; x=
	1796424714; bh=VXv/kFN7ww2SGJibuEfvKDPoQ0KxzjqZmgSknl4EgjU=; b=Y
	Wp5rmku1oTq6zVa3Q/9vpZ96U0HrbjQnqUKV29pLehnQtvYImLfxKKZSRfg05xsh
	xOYkLTFpAZnUbJEW9w8xEgxSQimE40+jfukNBzc+qdl3YaVwqAcCH/A0MlFV/YWq
	1qE9zmwBCz3++RGZSQV0eIvqwVpRjvh/x/yEHX8A8jO7KxUk5RV8aMssKSLhFP/J
	URQyCm3mclKP8WcDZC8Ksq6NpIMsNquu9Pk+qg/GRqG4qrUhSqlv2SPTwyZgtWz+
	Xkc49dxyna4MmmGC0B/YTXK+99Ms6Jpu0/qHz51gHmGCAIgpB4XY98FwRQI4ivpM
	MB/s2neG4Pjcak0kyG/kw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bsbernd.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796338314; d=bsbernd.com;
	mf=PGJlcm5kQGJzYmVybmQuY29tPg==;
	rt=PGxpbnV4LWtzZWxmdGVzdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:ewyH3h4u5MtxZHyMb83OMZf+g806yA/yaYs6ROH4AZlSZla
	Al25MXj/G7kSQhFq+e7S54ZeoNWNU5x9D/omUw9tu3X22iI5vncqoCDTNGry5PMh
	5w/33ZfguDKZBHyhM8ppoFGO9WuU2EW/7pzVmnXz0Ad+pSCdO9HxE22Ijx6HTt/0
	ysb1cFjDMLPUIHrgS0D89Xz+5Wx9jW5STIN2PhId9u7N3y0Tr0S87TLzD47MISLk
	t4Zp/jl4aJ/hS0ccCJ8KxlcbyKV0Ci1hhcKfvIZwNTC1LQOwBBtKJk+icouoRlaP
	T5Ctov2D2mjCu2UymGbgWPAg0AA2tFqln0XM3cg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=cc,content-language,content-transfer-encoding,content-type,
	date,feedback-id,from,in-reply-to,message-id,mime-version,
	references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:b6QBYxKLTQFaoS98g/hqJ4uqB833x7YLoDbGL7iUrdQ=:0eOTDGEPS9kXAiCp3csb0arbuTgzeUxRJ8Qi6vDv/dA=;
X-ME-Sender: <xms:ifIRa6Oy291Jv6gFpoGsPTVsKlLtbIwtnS0-c8MV-Fy48Obz_j-ReQ>
    <xme:ifIRa3MHxkPPfPdj8dDWY1Um8nEu8Mw0vdZmAEBz9iXKuYHfs1wqKOTxNua2rPBmV
    _g8p4Bs4Wr2NMqSYQPXB1K1AZboW9ZAtacaigSWKoAPjbvK-jlQFA>
X-ME-Received: <xmr:ifIRa6nBVFUxirWcy0KO4WKogdVtu8480dlzD1Xch4PQ4HyGODf9qwBLtpeduAjUVbStLM0uh-rAhOKC2DRuT0pbbrCzhQnn1lbVKCNWTRSXo9ftBw>
X-ME-Proxy-Cause: dmFkZTFMHjydXMIv6cYdsXxJVHPl15Cij84EtaDNG7vsiUbxZIRmuPdrwtjEO+EFWVvK54
    2TQLTDj/5DHcwUR3CYZ0akNIFh3jMavUUlUr2ro+kgGtJIGDmtyoyPO1RvtlNvIWWoMimb
    PuSMSRosgnQXrbev8WAdiBZnnK3DAw4lN/WQ5qaKH4Boz3JZS66oktAP03hBGGs+Wg04vH
    TF1jybeKeNQAd2lB1daW07uoZ1HB2THJvLxIqRxZQSSZVIMJyZThnO38po/WFd83zeg+EJ
    d6e0IkoNffZbv5BPwT7ZPIy18WnNqBaBryZ+5mIQ9catzwZy4TBA7mSwnZNyNsyG+pwDMo
    rpXZwbG2ZDlt64DD/ErrIv8dPG5jvxYzHM893npItoJKpEFTGWW/5ZIEjK+BfbxhRMTuWb
    jtT9bcLP4eLFYR/Z/VfQeLDUVcgjSUBquNZxOkEmClcyTkCbl8ouoKq+FRHJNU2oI4jGqP
    imJIdkBICTC2YnO5Fi8VcFhJSnkNG5BvL056FasodZhvKv3ZsltKg4NA/2T+rc9g3Dv+Fz
    GVMbf2u4krgU7rdnRx7RRvPbyVZv/UTGPv4q2aB9fXzjIo5wVEmvZbs6C5S9Sy+uIt0BAm
    JQ2Ydve2LlvtvyTVvtdTWB/bbJakhmkP+lyh4b506zEVCFr/FblGi5hCsZxQ
X-ME-Proxy: <xmx:ifIRa9sdxYdAsyz-p08VvT_nANwbzS5j5DnpgIV9LpJVfbeeYCgU7A>
    <xmx:ifIRa1qTbydflRJwXkRXNSDxbhhv5jTiOnRi0LlOjhh4FvT9KCONYA>
    <xmx:ifIRazcEDqmn3Xptl_f3wS-GW7qO2svIbocdU1mKalfZ7h6b7KKsbw>
    <xmx:ifIRa9luxu-tNDzfcl5dgj-x6U-L-oKBAu2K-egSQtOpwj146-d2qw>
    <xmx:ivIRa1sCTwUu3F5LpbiH4asZJU7hCGFBI3ByPjclC5oKMgW0DTlFoSQ8>
Feedback-ID: i5c2e48a5:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 17:51:51 -0500 (EST)
Message-ID: <642fad6a-7a9f-4c63-81d9-abc336918b4f@bsbernd.com>
Date: Thu, 3 Dec 2026 23:51:50 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 2/3] fuse: add FUSE_OPEN_ATOMIC
To: Jimmy Zuber <jamz@amazon.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: fuse-devel@lists.linux.dev, linux-kselftest@vger.kernel.org,
 Shuah Khan <shuah@kernel.org>, Jim Harris <jiharris@nvidia.com>,
 Horst Birthelmer <horst@birthelmer.de>, Luis Henriques <luis@igalia.com>,
 NeilBrown <neil@brown.name>, Joanne Koong <joannelkoong@gmail.com>,
 John Groves <John@groves.net>
References: <20261121001608.996811-1-jamz@amazon.com>
 <20261121001608.996811-3-jamz@amazon.com>
From: Bernd Schubert <bernd@bsbernd.com>
Content-Language: fr, en-US, de-DE, ru-RU
In-Reply-To: <20261121001608.996811-3-jamz@amazon.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 11/21/26 01:16, Jimmy Zuber wrote:
> Add FUSE_OPEN_ATOMIC, a request that combines FUSE_LOOKUP with FUSE_OPEN
> or FUSE_CREATE. With this patch, the kernel sends it from
> ->atomic_open(), so that an open() of a name that is not in the dcache
> needs one request instead of two. Returning -ENOSYS triggers fallback to
> the old behavior, starting with the open() that received it.
> 
> This patch defines the request as struct fuse_open_atomic_in followed by
> the name and, with O_CREAT, the extensions of FUSE_CREATE. The request
> carries per-request flags (atomic_flags). A server must ignore
> atomic_flags bits that it does not implement and must return the bits it
> honored in the reply. This patch defines the reply as the fixed-size
> struct fuse_open_atomic_out: the entry with its attributes as struct
> fuse_statx, the flags FUSE_OPEN_ATOMIC_OPENED and
> FUSE_OPEN_ATOMIC_CREATED, and fuse_open_out.
> 
> For an existing regular file, the server must either open it or return
> only the entry, and for any other file type it must return only the
> entry. For a missing name, the server must create and open a regular
> file with O_CREAT, and return a zero nodeid or -ENOENT without O_CREAT.
> With this patch, the kernel returns -EIO for any other reply.
> 
> With this patch, the VFS checks permissions after the reply, as it does
> on other filesystems with ->atomic_open(), so the server can see
> FUSE_OPEN_ATOMIC and FUSE_RELEASE for a file that open() then refuses.
> The kernel clears O_TRUNC in the request and truncates with FUSE_SETATTR
> after the permission check. An open without FOPEN_KEEP_CACHE drops the
> cached pages when the reply arrives, as FUSE_CREATE does.
> 
> Not supported: O_DIRECTORY, O_EXCL without O_CREAT, O_TRUNC on a server
> with FUSE_ATOMIC_O_TRUNC, and servers in no-open mode. These opens fall
> back to FUSE_LOOKUP, FUSE_OPEN and FUSE_CREATE.
> 
> If the server opens an existing DAX file, the kernel releases it and
> opens it again with FUSE_OPEN, which handles DAX.
> 
> Signed-off-by: Jimmy Zuber <jamz@amazon.com>
> ---
>  fs/fuse/dir.c             | 281 ++++++++++++++++++++++++++++++++++++++
>  fs/fuse/fuse_i.h          |   3 +
>  fs/fuse/fuse_trace.h      |   1 +
>  include/uapi/linux/fuse.h |  75 +++++++++-
>  4 files changed, 359 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
> index a719e3516e187..9c6b5fb709cb8 100644
> --- a/fs/fuse/dir.c
> +++ b/fs/fuse/dir.c
> @@ -955,6 +955,280 @@ static void fuse_statx_to_attr(struct fuse_statx *sx, struct fuse_attr *attr)
>  	attr->blksize = sx->blksize;
>  }
>  
> +/* Release the server's open of a reply that the kernel drops, or free @ff */
> +static void fuse_open_atomic_drop(struct fuse_file *ff,
> +				  struct fuse_open_atomic_out *outarg,
> +				  unsigned int flags)
> +{
> +	if (!(outarg->flags & FUSE_OPEN_ATOMIC_OPENED)) {
> +		fuse_file_free(ff);
> +		return;
> +	}
> +	ff->fh = outarg->open.fh;
> +	ff->nodeid = outarg->nodeid;
> +	fuse_sync_release(NULL, ff, flags & ~(O_CREAT | O_EXCL));
> +}
> +
> +static bool fuse_open_atomic_valid(const struct fuse_open_atomic_in *inarg,
> +				   struct fuse_open_atomic_out *outarg,
> +				   struct fuse_attr *attr, unsigned int flags)
> +{
> +	bool opened = outarg->flags & FUSE_OPEN_ATOMIC_OPENED;
> +	bool created = outarg->flags & FUSE_OPEN_ATOMIC_CREATED;
> +
> +	if ((outarg->flags &
> +	     ~(FUSE_OPEN_ATOMIC_OPENED | FUSE_OPEN_ATOMIC_CREATED)) ||
> +	    outarg->padding || outarg->reserved)
> +		return false;
> +	if (outarg->atomic_flags & ~inarg->atomic_flags)
> +		return false;
> +	if (created && (!opened || !(flags & O_CREAT)))
> +		return false;
> +	/* O_EXCL: the server creates the file or returns -EEXIST */
> +	if ((flags & O_EXCL) && !created)
> +		return false;
> +	/* A zero nodeid: the name does not exist */
> +	if (!outarg->nodeid)
> +		return !opened && !(flags & O_CREAT);
> +	if (invalid_nodeid(outarg->nodeid) || fuse_invalid_attr(attr) ||
> +	    (outarg->stat.mask & STATX_BASIC_STATS) != STATX_BASIC_STATS)
> +		return false;
> +	return !opened || S_ISREG(attr->mode);
> +}
> +
> +static int fuse_open_atomic_send(const struct mnt_idmap *idmap,
> +				 struct inode *dir, struct dentry *entry,
> +				 unsigned int flags, umode_t mode,
> +				 struct fuse_open_atomic_in *inarg,
> +				 struct fuse_open_atomic_out *outarg)
> +{
> +	struct fuse_mount *fm = get_fuse_mount(dir);
> +	FUSE_ARGS(args);
> +	bool locked = false;
> +	int err;
> +
> +	/* The VFS truncates after may_open() */
> +	inarg->flags = flags & ~(O_NOCTTY | O_TRUNC | __O_REGULAR);
> +	inarg->mode = mode;
> +	inarg->umask = current_umask();
> +	inarg->sx_mask = STATX_BASIC_STATS;
> +	args.opcode = FUSE_OPEN_ATOMIC;
> +	args.nodeid = get_node_id(dir);
> +	args.in_numargs = 2;
> +	args.in_args[0].size = sizeof(*inarg);
> +	args.in_args[0].value = inarg;
> +	args.in_args[1].size = entry->d_name.len + 1;
> +	args.in_args[1].value = entry->d_name.name;
> +	args.out_numargs = 1;
> +	args.out_args[0].size = sizeof(*outarg);
> +	args.out_args[0].value = outarg;
> +
> +	if (flags & O_CREAT) {
> +		err = get_create_ext(idmap, &args, dir, entry, mode);
> +		if (err)
> +			return err;
> +	} else {
> +		/* Locked as for FUSE_LOOKUP */
> +		idmap = &invalid_mnt_idmap;
> +		locked = fuse_lock_inode(dir);
> +	}
> +	err = fuse_simple_idmap_request(idmap, fm, &args);
> +	fuse_unlock_inode(dir, locked);
> +	free_ext_value(&args);
> +	return err;
> +}
> +
> +/* Instantiate @entry with @inode, without opening it */
> +static int fuse_open_atomic_no_open(struct file *file, struct dentry *entry,
> +				    struct inode *inode, int epoch,
> +				    struct fuse_open_atomic_out *outarg)
> +{
> +	/*
> +	 * @entry can be a hashed negative dentry (O_CREAT on a cached
> +	 * name), which d_splice_alias() accepts.
> +	 */
> +	struct dentry *res = d_splice_alias(inode, entry);
> +	u64 time = fuse_time_to_jiffies(outarg->entry_valid,
> +					outarg->entry_valid_nsec);
> +
> +	if (!IS_ERR(res)) {
> +		fuse_dentry_set_epoch(res ?: entry, epoch);
> +		fuse_dentry_settime(res ?: entry, time);
> +	}
> +	return finish_no_open(file, res);
> +}
> +
> +/* Open @file with the server's open from @outarg */
> +static int fuse_open_atomic_finish(struct file *file, struct dentry *entry,
> +				   struct inode *inode, int epoch,
> +				   struct fuse_file *ff,
> +				   struct fuse_open_atomic_out *outarg,
> +				   unsigned int flags)
> +{
> +	u64 time = fuse_time_to_jiffies(outarg->entry_valid,
> +					outarg->entry_valid_nsec);
> +	int err;
> +
> +	if (outarg->flags & FUSE_OPEN_ATOMIC_CREATED)
> +		file->f_mode |= FMODE_CREATED;
> +	/* Stored for fuse_finish_open() */
> +	ff->args->open_outarg = outarg->open;
> +	ff->fh = outarg->open.fh;
> +	ff->open_flags = outarg->open.open_flags;
> +	ff->nodeid = outarg->nodeid;
> +	/* NULL for a regular file */
> +	d_splice_alias(inode, entry);
> +	fuse_dentry_set_epoch(entry, epoch);
> +	fuse_dentry_settime(entry, time);
> +
> +	err = generic_file_open(inode, file);
> +	if (!err) {
> +		file->private_data = ff;
> +		err = finish_open(file, entry, fuse_finish_open);
> +	}
> +	if (!err) {
> +		if (!(ff->open_flags & FOPEN_KEEP_CACHE))
> +			invalidate_inode_pages2(inode->i_mapping);
> +	} else if (!(file->f_mode & FMODE_OPENED)) {
> +		/* fput() releases a file that finish_open() opened */
> +		fuse_sync_release(get_fuse_inode(inode), ff,
> +				  flags & ~(O_CREAT | O_EXCL));
> +	}
> +	return err;
> +}
> +
> +/*
> + * Send FUSE_LOOKUP plus FUSE_OPEN or FUSE_CREATE as one FUSE_OPEN_ATOMIC
> + * request.  The VFS checks permissions after the reply.  Returns 1 after
> + * -ENOSYS; the caller then uses FUSE_LOOKUP.
> + */
> +static int fuse_open_atomic(const struct mnt_idmap *idmap, struct inode *dir,
> +			    struct dentry *entry, struct file *file,
> +			    unsigned int flags, umode_t mode)
> +{
> +	struct fuse_mount *fm = get_fuse_mount(dir);
> +	struct fuse_conn *fc = fm->fc;
> +	struct fuse_open_atomic_in inarg = {};
> +	struct fuse_open_atomic_out outarg = {};
> +	struct fuse_forget_link *forget;
> +	struct inode *inode = NULL;
> +	struct fuse_attr attr;
> +	u64 attr_version, evict_ctr;
> +	struct fuse_file *ff;
> +	bool created;
> +	int epoch, err;
> +
> +	if (entry->d_name.len > fc->name_max)
> +		return -ENAMETOOLONG;
> +	forget = fuse_alloc_forget();
> +	ff = fuse_file_alloc(fm, true);
> +	err = -ENOMEM;
> +	if (!forget || !ff)
> +		goto out_free;
> +	if (!fc->dont_mask)
> +		mode &= ~current_umask();
> +
> +	epoch = atomic_read(&fc->epoch);
> +	attr_version = fuse_get_attr_version(fc);
> +	evict_ctr = fuse_get_evict_ctr(fc);
> +	err = fuse_open_atomic_send(idmap, dir, entry, flags, mode, &inarg,
> +				    &outarg);
> +	if (err == -ENOSYS) {
> +		fc->no_open_atomic = 1;
> +		err = 1;
> +	} else if (err == -EEXIST) {
> +		fuse_invalidate_entry(entry);
> +	}
> +	if (err)
> +		goto out_free;
> +
> +	fuse_statx_to_attr(&outarg.stat, &attr);
> +	attr.flags = outarg.attr_flags;
> +	err = -EIO;
> +	if (!fuse_open_atomic_valid(&inarg, &outarg, &attr, flags))
> +		goto out_reject;
> +	created = outarg.flags & FUSE_OPEN_ATOMIC_CREATED;
> +	if (created) {
> +		/* As for FUSE_CREATE: a new file has current attributes */
> +		attr_version = 0;
> +		evict_ctr = 0;
> +		fuse_dir_changed(dir);
> +	}
> +	if (outarg.nodeid) {
> +		inode = fuse_iget(dir->i_sb, outarg.nodeid, outarg.generation,
> +				  &attr, ATTR_TIMEOUT(&outarg), attr_version,
> +				  evict_ctr);
> +		err = -ENOMEM;
> +		if (!inode)
> +			goto out_reject;
> +		kfree(forget);
> +		forget = NULL;
> +		err = -EIO;
> +		if (fuse_is_bad(inode))
> +			goto out_reject;
> +		fuse_advise_use_readdirplus(dir);
> +	}
> +
> +	/* An existing DAX file opens in ->open() */
> +	if (!(outarg.flags & FUSE_OPEN_ATOMIC_OPENED) ||
> +	    (!created && IS_DAX(inode))) {
> +		kfree(forget);
> +		fuse_open_atomic_drop(ff, &outarg, inarg.flags);
> +		return fuse_open_atomic_no_open(file, entry, inode, epoch,
> +						&outarg);
> +	}

Hmm, how about doing as in f622d990de63c3e3d0b1546ce49c2b129e50cb52?
The alternative would be better comment - "An existing DAX file..."
explains the code, but not the reason. Maybe

/* DAX needs special handling, better not with complex atomic open */

And then John could handle DAX later if useful.

In anyway, minor nit and could be ignored.

> +	return fuse_open_atomic_finish(file, entry, inode, epoch, ff, &outarg,
> +				       inarg.flags);
> +
> +out_reject:
> +	fuse_open_atomic_drop(ff, &outarg, inarg.flags);
> +	/* The server can have created the name: drop it and the dir attrs */
> +	fuse_invalidate_entry(entry);
> +	if (flags & O_CREAT)
> +		fuse_dir_changed(dir);
> +	iput(inode);
> +	if (forget && outarg.nodeid)
> +		fuse_chan_queue_forget(fc->chan, forget, outarg.nodeid, 1);
> +	else
> +		kfree(forget);
> +	return err;
> +
> +out_free:
> +	if (ff)
> +		fuse_file_free(ff);
> +	kfree(forget);
> +	return err;
> +}
> +
> +static bool fuse_use_open_atomic(struct fuse_conn *fc, struct dentry *entry,
> +				 struct file *file, unsigned int flags)
> +{
> +	if (fc->no_open_atomic || fc->no_open)
> +		return false;
> +
> +	/* With atomic_o_trunc, ->open() truncates, after may_open() */
> +	if ((file->f_flags & O_TRUNC) && fc->atomic_o_trunc)
> +		return false;
> +
> +	if (flags & O_CREAT)
> +		return true;
> +
> +	/* Without O_CREAT, a dentry not in lookup is a valid negative dentry */
> +	if (!d_in_lookup(entry))
> +		return false;
> +
> +	/*
> +	 * O_EXCL without O_CREAT can mean the VFS cleared O_CREAT: with
> +	 * FUSE_LOOKUP, do_open() fails with -EEXIST and the server sees only
> +	 * FUSE_LOOKUP.
> +	 */
> +	if (flags & O_EXCL)
> +		return false;
> +
> +	/* The server opens only regular files in FUSE_OPEN_ATOMIC */
> +	return !(flags & O_DIRECTORY);
> +}
> +
>  static int fuse_mknod(const struct mnt_idmap *, struct inode *, struct dentry *,
>  		      umode_t, dev_t);
>  static int fuse_atomic_open(struct inode *dir, struct dentry *entry,
> @@ -968,6 +1242,13 @@ static int fuse_atomic_open(struct inode *dir, struct dentry *entry,
>  	if (fuse_is_bad(dir))
>  		return -EIO;
>  
> +	if (fuse_use_open_atomic(fc, entry, file, flags)) {
> +		err = fuse_open_atomic(idmap, dir, entry, file, flags,
> +				       mode | S_IFREG);
> +		if (err <= 0)
> +			return err;
> +	}
> +
>  	if (d_in_lookup(entry)) {
>  		struct dentry *res = fuse_lookup(dir, entry, 0);
>  		if (res || d_really_is_positive(entry))
> diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
> index a033b0bc45762..abe24ebb6325b 100644
> --- a/fs/fuse/fuse_i.h
> +++ b/fs/fuse/fuse_i.h
> @@ -618,6 +618,9 @@ struct fuse_conn {
>  	/** @no_create: Is create not implemented by fs? */
>  	unsigned no_create:1;
>  
> +	/** @no_open_atomic: Is FUSE_OPEN_ATOMIC not implemented by fs? */
> +	unsigned no_open_atomic:1;
> +
>  	/** @no_bmap: Is bmap not implemented by fs? */
>  	unsigned no_bmap:1;
>  
> diff --git a/fs/fuse/fuse_trace.h b/fs/fuse/fuse_trace.h
> index 60baa10bbcb99..54d7a1891c382 100644
> --- a/fs/fuse/fuse_trace.h
> +++ b/fs/fuse/fuse_trace.h
> @@ -58,6 +58,7 @@
>  	EM( FUSE_SYNCFS,		"FUSE_SYNCFS")		\
>  	EM( FUSE_TMPFILE,		"FUSE_TMPFILE")		\
>  	EM( FUSE_STATX,			"FUSE_STATX")		\
> +	EM( FUSE_OPEN_ATOMIC,		"FUSE_OPEN_ATOMIC")	\
>  	EMe(CUSE_INIT,			"CUSE_INIT")
>  
>  /*
> diff --git a/include/uapi/linux/fuse.h b/include/uapi/linux/fuse.h
> index 616430a2973c6..c2f0699771c2c 100644
> --- a/include/uapi/linux/fuse.h
> +++ b/include/uapi/linux/fuse.h
> @@ -257,6 +257,9 @@
>   *  - add backing_id_64 to fuse_open_out
>   *  - add FUSE_NOTIFY_BACKING_MAP, fuse_notify_backing_map_out, fuse_extent
>   *  - add FUSE_BACKING_MAP_CREATE, FUSE_BACKING_MAP_CYCLIC
> + *
> + *  7.48
> + *  - add FUSE_OPEN_ATOMIC, fuse_open_atomic_in and fuse_open_atomic_out
>   */
>  
>  #ifndef _LINUX_FUSE_H
> @@ -292,7 +295,7 @@
>  #define FUSE_KERNEL_VERSION 7
>  
>  /** Minor version number of this interface */
> -#define FUSE_KERNEL_MINOR_VERSION 47
> +#define FUSE_KERNEL_MINOR_VERSION 48
>  
>  /** The node ID of the root inode */
>  #define FUSE_ROOT_ID 1
> @@ -699,6 +702,12 @@ enum fuse_opcode {
>  	FUSE_STATX		= 52,
>  	FUSE_COPY_FILE_RANGE_64	= 53,
>  
> +	/*
> +	 * FUSE_OPEN_ATOMIC is FUSE_LOOKUP plus FUSE_OPEN or FUSE_CREATE in one
> +	 * request.  See struct fuse_open_atomic_in.
> +	 */
> +	FUSE_OPEN_ATOMIC	= 54,
> +
>  	/* CUSE specific operations */
>  	CUSE_INIT		= 4096,
>  
> @@ -848,6 +857,70 @@ struct fuse_open_out {
>  	uint64_t	backing_id_64;
>  };
>  
> +/*
> + * FUSE_OPEN_ATOMIC request: fuse_open_atomic_in, then the name.  With
> + * O_CREAT, the extensions of FUSE_CREATE (security context, supplementary
> + * group) follow the name.
> + *
> + * @flags: open(2) flags, without O_TRUNC and O_NOCTTY
> + * @mode, @umask: as in fuse_create_in
> + * @open_flags: 0
> + * @atomic_flags: request variants.  The server must ignore the bits that
> + *	it does not implement, and must set the bits that it honored in the
> + *	atomic_flags of the reply.  A later atomic_flags bit can define a
> + *	longer reply.
> + * @sx_mask: STATX_... attributes that the kernel asks for
> + *
> + * The server must reply with fuse_open_atomic_out as follows:
> + * - O_CREAT | O_EXCL on an existing name: -EEXIST.
> + * - An existing regular file: open it and set FUSE_OPEN_ATOMIC_OPENED, or
> + *   return the entry only.
> + * - An existing file of another type: the entry only.
> + * - A missing name with O_CREAT: create and open a regular file, and set
> + *   FUSE_OPEN_ATOMIC_OPENED and FUSE_OPEN_ATOMIC_CREATED.
> + * - A missing name without O_CREAT: a zero nodeid, or -ENOENT.
> + *
> + * For a nonzero nodeid, @stat must contain at least STATX_BASIC_STATS, and
> + * the reply takes a lookup reference, as for FUSE_LOOKUP.  A file that the
> + * server opens gets FUSE_RELEASE, as for FUSE_CREATE.
> + */
> +struct fuse_open_atomic_in {
> +	uint32_t	flags;
> +	uint32_t	mode;
> +	uint32_t	umask;
> +	uint32_t	open_flags;	/* FUSE_OPEN_... */
> +	uint32_t	atomic_flags;
> +	uint32_t	sx_mask;
> +	uint64_t	reserved[2];
> +};
> +
> +/*
> + * fuse_open_atomic_out flags
> + * FUSE_OPEN_ATOMIC_OPENED: the server opened the file, and @open is valid
> + * FUSE_OPEN_ATOMIC_CREATED: the server created the file, for O_CREAT
> + * The other bits, padding and reserved in fuse_open_atomic_out must be zero.
> + * @open is fuse_open_out as of protocol 7.48; later fields of fuse_open_out
> + * reach this reply only with an atomic_flags bit.
> + */
> +#define FUSE_OPEN_ATOMIC_OPENED		(1 << 0)
> +#define FUSE_OPEN_ATOMIC_CREATED	(1 << 1)
> +
> +struct fuse_open_atomic_out {
> +	uint64_t	nodeid;
> +	uint64_t	generation;
> +	uint64_t	entry_valid;
> +	uint64_t	attr_valid;
> +	uint32_t	entry_valid_nsec;
> +	uint32_t	attr_valid_nsec;
> +	uint32_t	flags;		/* FUSE_OPEN_ATOMIC_OPENED, ... */
> +	uint32_t	attr_flags;	/* FUSE_ATTR_... */
> +	uint32_t	atomic_flags;	/* honored request atomic_flags */
> +	uint32_t	padding;
> +	uint64_t	reserved;
> +	struct fuse_statx stat;
> +	struct fuse_open_out open;
> +};
> +
>  struct fuse_release_in {
>  	uint64_t	fh;
>  	uint32_t	flags;

Reviewed-by: Bernd Schubert <bernd@bsbernd.com>

