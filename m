Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982204;
	b=NJXprMrmpNRzRXaoZNlH9zm2Bwxb+CRTBKuIsaQ5LkZwST7FLhAk2jvVDXdMmro+jd80
	 g5lO2/X0M29T688AXrWQl+x9IunQWj+hiyxJqAHoGE8noqJPS3kV5hdLLpSgUoP2E/6FR
	 pQdN0l2NZ4BW0fDa1rFSKM5ND0bbxocQvhpzdpROpovw1r5TA8nvd+MRKW2LD5eOBaUFq
	 mdHF5cDzrPnv+K/o4vY8xIghXZl25Y9dky8Aqwc3aw7EoTOm8fQrVzgCNeEZKp/cwVV5p
	 TDyV74FOzLGmFxYpNw+lC1G+pMilajvpphAf5ertuRg34v7zbObHngt2jqRxfvO4aMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982204;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AJVVTur7Y4SFNLTiq8BX39CjEikjEU6HYv5KlMRSOsE=;
	b=H7jSaZiP+nida8gauWcaQJUx2ahtJZnZbBjJrDh2FdtApWvAEH2crdu+2BdTEg47y130
	 39/kZygmViEX8MT0C25jaVbxiFI3frRP4gjv1XBjTXsiRzEKezmHFo0tyjI2NpiNtOxW+
	 heGhrOHz3wkW7kayuUMVlBeHSHDIxrCgIPPAwe1kSo4ebaqb6+y5Tml8bvz8Om8kT9Eli
	 rNx35P5XlIoOV2VmGYzcJ1omQydItmlB2CzengppXHXyUjvbVnkgnxnRIJbKcFQF5xkQt
	 T7r6uLPGyFwyPZoZt/836XK3x1K41Kh7LbZfCvlfyVFSmli403a3//TRcKMxfWnK6Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FW7tj8ft;
	arc=none smtp.remote-ip=95.215.58.41
Received: from mta1.migadu.com (out-41.mta1.migadu.com [95.215.58.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800A8606A681
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 09:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800A8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FW7tj8ft
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zij7+n1VeO0pNdtHTiix4UsyVj/0Fh62jMUo0Ytr1sM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796982199; v=1; x=1797586999;
 b=FW7tj8ftbSMF1aVbTITtfuyQSX5K409fPpx11S0ZRGanJBtxczMuED4PFQ7hcYkexx3fW6Ft
 UByenNN3KPdEkcCk02qWAlodJStPKW7xRsId1tUAx35abmLn8vAgVIXB+NTEnd2erksTNazy67c
 aOZ54yiEbNYlg1/dgRUDfdhw=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 8308c0ffeac6f958;
	Fri, 11 Dec 2026 09:43:19 +0000
X-Mizu-Trace-ID: 8308c0ffeac6f958
X-Migadu-Flow: FLOW_OUT
Date: Fri, 11 Dec 2026 17:43:10 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
	pabeni@redhat.com, edumazet@kernel.org, willemb@google.com,
	dsahern@kernel.org, horms@kernel.org, shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 0/2] selftests: fib_nexthops: Reduce run time to
 under a minute
Message-ID: <axvFri4NUKDXaagf@fedora>
References: <20261210114219.2103883-1-idosch@nvidia.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210114219.2103883-1-idosch@nvidia.com>

On Thu, Dec 10, 2026 at 01:42:17PM +0200, Ido Schimmel wrote:
> The selftest takes over 20 minutes to complete, mainly because of the
> 5 minute sleep in the four torture tests. It is therefore frustrating
> to run as part of the development process and it also consumes valuable
> time in the netdev CI.
> 
> Patch #1 reduces this sleep to 5 seconds while triggering the original
> bugs these tests are meant to catch more reliably than before. This is
> done by increasing the rate at which nexthop groups are replaced and
> their members are deleted.
> 
> Patch #2 further reduces the run time by making sure that the VXLAN FDB
> entry is aged out after the configured 1 second ageing time instead of
> after 10 seconds.
> 
> With both patches:
> 
>  # time ./fib_nexthops.sh
>  [...]
>  Tests passed: 274
>  Tests failed:   0
>  Tests skipped:  0
> 
>  real	0m43.861s
> 
> Ido Schimmel (2):
>   selftests: fib_nexthops: Reduce torture tests run time
>   selftests: fib_nexthops: Reduce FDB ageing test run time
> 
>  tools/testing/selftests/net/fib_nexthops.sh | 124 ++++++++------------
>  1 file changed, 46 insertions(+), 78 deletions(-)
> 
> -- 
> 2.56.1
> 

Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
