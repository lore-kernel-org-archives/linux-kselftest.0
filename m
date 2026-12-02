Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192905;
	b=TcWVHj3RNw5+shygntn92vxDKWdjrvH8o4DLDgsW8/vUqvzr8PsJDoqF7k7U5oAgh4BD
	 UxVeHQIMr9c0lqirI8YdLOPCOTJ7njAYdtsFaKdBQvj5B2Y9Jr9M27XP17ZKI7lxT5tQf
	 8teLoLKsjeD0cy9jeBBLHxAvNQTZyQ6KYQEiqzkHMoLkNL8+1cir0rURlwHMQ8pH/LNhN
	 E3z++YZYw4s9sw9a0iQCsa1cAyrAD+ydSMEO8gFpy28DNvjfTXfEOx1VM0N534qY6KyHA
	 XIsB83KxfkzQPulyI1Zu40oXHepBBs4vp6DBCT4b2e4hdGrEu+E8tKKnRWi+6wPkZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192905;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xxGBXiOJh7OvQ5pR2ju4z1ruIM0msU5odWpvE5DBt68=;
	b=aMYbr9f/w0YkdUdJEu5DssP7m/vdmPdjWFBzCn31kxb2dKcrz6xwWtSeuxMWwF8pD1r5
	 wzT3oJ4KtM2TpUnOP2c5/J1kcDQHbOQp5Hfekhhwx5bbXBJyA8QVcvn+1roS3wsUbIhD7
	 BGHBrDzIFUXcKoqIn0DXhiFblfoRzPCjx+g/miiYZ16kZUiFn5HGESx5HTqQDfHgvaCHm
	 IuUjZDywphjDg/qRhLI2GoO1U1J78GEwzDsRIwlD8wTADI3ZZ2MszInC1ic1NQA+HzjHQ
	 OLDnug0389DEyPYT8HWVwZkT77gzgkTRQTTGmf3ESkKgc+2RftGm51oqudEZyXNqqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KuHa5YXb;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="aoD3oi/R";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4480C606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 06:28:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4480C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KuHa5YXb;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=aoD3oi/R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796192903;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xxGBXiOJh7OvQ5pR2ju4z1ruIM0msU5odWpvE5DBt68=;
	b=KuHa5YXbmPYk+8cGW2KpSiJmz4WN2tNIUua3EYQEGvlJYVuPbUVqFdj8yg5TihSBzwBd8Q
	5MWZ+2OWz2uOA79tRDZxE0jj/VYb2upmr4TTeq0gId/a+zQFNTzvZIO3GrpTnZLfHtf/9t
	TUEehIkGP0D8xrgjuqJqAO8ZWfeUtKc=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-132-g7jlfUlcPzOfX8Q7FeD3IQ-1; Wed, 2 Dec 2026 06:28:21 +0000
X-MC-Unique: g7jlfUlcPzOfX8Q7FeD3IQ-1
X-Mimecast-MFC-AGG-ID: g7jlfUlcPzOfX8Q7FeD3IQ_1796192900
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so9591085eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 22:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796192900; x=1796797700; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xxGBXiOJh7OvQ5pR2ju4z1ruIM0msU5odWpvE5DBt68=;
        b=aoD3oi/RWUSgVNoSbNlvEeCHMVHYUFdw1lBejpNMaiNpIxi/zhodJnBYA0jVuGrKal
         T02eZGo2ePmqwIhuReye2eNRW/36QNEmTJTmFhwe13JB97A6H3453B+Ror5a8tPmBzG5
         0gPlDVQ5MOpPJXA0MagDeYp2bCi1DKGTqkUB4RP8IBjRYRdLwiqdnoHrWaCeqFFsLkhr
         /Y1WdwiqrsOn2hFEG4b8TZ9WWt2EzZwnVcaPx6ZqOTnAT3493DtKCPX3W9EiPJl6C3mV
         8jUbIJKyCVvb1sxGpKHjfIYEBF9nF5R5cz/HjbmrbZlYQIfIRe4h86QCYg1oHHlUi5bX
         5gXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192900; x=1796797700;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xxGBXiOJh7OvQ5pR2ju4z1ruIM0msU5odWpvE5DBt68=;
        b=zrgJ5FRGWuaDAhSKtLtk8mSXszrKqheakoLDj0vaYvazlJcMpNniut0d2Kgwkk/iO1
         l2wh2uakjuts8NHcQ/hC/9WfzlGlqxMVI6aw9o3a2milyytdS9GuL8MKYCuKIUIjePcr
         tSb70KBQUSOKZdnEuGQzdgXCIiqBYC4fMRZ9xTHZdJQftlLGIyixJVlHh1b1+7SLNGrl
         VXZbpv5PfZAlqojvc8yvIHa6Io1AM/5OZlrxEbRybIqHm3gyF/jqVw3k7AA9rzW4vP3M
         sDILW6KKl351K+kg9Z/qbtmHLFB5gub1wNaab8aRXiK28AnmJ9I1ESNbK8PxjZ5WxAbC
         xlew==
X-Forwarded-Encrypted: i=1; AL+hErEfnoZhjHa/D7pQLE57YVkKwTDdRfjStWPFoTKIhywrCuk91TMM1zsg2pUrF6MZWAH1YClRuD+gf5+XYiZ1yO8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hWjmuQmxIAT3JMnh7yHtOLTAiC4hbuofz/DSmQ62K4Gzqxuog
	Ddq3aqrJWbo9C4i56Nw7DM7BCuMYJXLfAqFvJPFWmpcmfAGA9R38X61geINU12W5E0YyKoniCoR
	b3dLF1jBJgaPgoVClQVdLNO/WD3MhIHKzN694n6Y5Jly6cqix+mgjrmuLr3hn/HPAwNI+
X-Gm-Gg: AZFdTZcK8MrDfo/ibFD8GFgod9Xh3hftDRu1f+ITGpxF+N0sX/shN/Qrdvrly9PA1Cl
	Z+BX8O7pCP/IYt/2jnxkj1phHRi7GH4tk8G/MRMepY6ZfufBJCtM+nYQdIpZVJvGAVYYLEzUcDW
	bGJNHgs4NzHPreouOvXyzXdwW+j50lhKlD8bwMEKR+8+SvP/tn/MuqzCvzHvviVomRTdo/pe8kq
	n45+4SuDUo8aQ85GqwgOeRkILm5NAfHWZcIAeanJUSLAFEOvQqomUryi1d7otTmSe9bZLS1OBC9
	qJeijKWiEC3Zdz8UeyAFnmdhw6mAigxaY+lZ1e/0Jz/7P0U5qo9J9zXmc2m5YbHkKfFpkxQmDTN
	w98/zOs+i4q7bLTqnt86nsoxBHKFZRWsVAP3L08QhQkTU
X-Received: by 2002:a05:7301:d805:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-385ce953221mr37072885eec.30.1796192900209;
        Tue, 01 Dec 2026 22:28:20 -0800 (PST)
X-Received: by 2002:a05:7301:d805:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-385ce953221mr37072860eec.30.1796192899459;
        Tue, 01 Dec 2026 22:28:19 -0800 (PST)
Received: from redhat.com ([2401:4900:1f27:d78:e666:5427:b8d:48a6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm29004470eec.22.2026.12.01.22.28.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:28:19 -0800 (PST)
Date: Wed, 2 Dec 2026 11:58:13 +0530
From: Utkarsh Singh <utsingh@redhat.com>
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v2 0/5] ublk: fix completion of short READ/WRITE
Message-ID: <aw-6fetaQv2f9oFb@redhat.com>
References: <20261201095153.1012606-1-tom.leiming@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261201095153.1012606-1-tom.leiming@gmail.com>

On Tue, Dec 01, 2026 at 03:51:46AM -0600, Ming Lei wrote:
>Hi Jens,
>
>Since commit a8a79eba22dc ("ublk: lift checks out of
>ublk_{,un}map_io()"), a short result from the ublk server is ignored for
>WRITE, and for READ on user copy, zero copy, auto buffer registration
>and shmem zero copy devices: the request is completed in full.
>
I tested this patch series on fe6ff8d5d675 ("Linux 7.4-rc5"), x86_64.

test_loop_09.sh and test_stripe_01..06.sh pass. I traced loop_09 to
check nothing was silently skipped: all six modes run and NR_RUN
reaches 6. Also confirmed the original failure on plain v7.4-rc5 --
dd reported 17 blocks written with rc=0 while 60K never reached the
backing file -- and its absence with the series applied.

For patch 2 I hacked fault_inject to complete READ/WRITE with an
injected byte count. With dd bs=4096 (blk_rq_bytes 4096, logical
block size 512):

   io->res = 100   (not block aligned)       -> EIO
   io->res = 0                               -> EIO
   io->res = 8192  (> blk_rq_bytes, aligned) -> EIO
   io->res = 4096  (full length)             -> completes normally
   io->res = 2048  (short but aligned)       -> requeued, completes

So all three rejection branches fire and a legitimate short result is
still requeued rather than rejected. Happy to post the fault_inject
--bad_res knob separately if useful.

Patch 4 is untested: kublk has no zoned target, so a short zone append
can't be exercised from the suite at all.

Tested-by: Utkarsh Singh <utsingh@redhat.com>
