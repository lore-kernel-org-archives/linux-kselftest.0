Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419892;
	b=Zl3DGkO5QOOES9XnhHD077wbSMgg8TXsmrokUgNBF/1p+R/q+NE/uvh7rM20nxHoryXF
	 JJMq/yO1nH95Nnplg/cNvmaE9x6A8E9lGHpUCAAbedWpaTMR6P0VFx1G89PvxvwY+sI3h
	 VWqT6403TEInSsQ+P77ykJGQ7QqofstUqLKyEnlg8b8VbwvQ3tuyCEPZtVjMKYZkhoLd+
	 WLQ+8rD8bRssJzFAf2FwuSZlI5Zh5CXIzvaIisqqZQA9F44v6Tqgdqz7PYRu5BfxMxjE4
	 oN8Z8QNacqUR5k6arZ/PHcqbl8QgTr73eQyrAPfi8YMDz4nN4Z2VdsqQ8e5TV9sYgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419892;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=e9OM/qUME9Doew7sVUP8lRZfdHmynVr4D358Qvb7If4=;
	b=ZABlPpkZWsApR4LQ0W9wNUroC/myh6gHu5kbpE0EUXxRelLdeE9BnEHVMxTXEQh3MiqS
	 tLBO85NMlJ6VAcoBW112NWu0t0oFha+SD0caUSF0u+2LKDMdZJId1w01ibJ6rXXadzB2B
	 VzsD+M0cBzs0uzno3R4Cno/bbBNLFpjdkFcBZQme0un6U4ipORMBLQMBfyFczx0VXrv9e
	 7mCa+VDNUb2l7Nf/B0sL6LaDqkh3iE24Jjx/3dYKUXpDoqNFJ+T30HwMkdn/ioMNuI0HD
	 VdyLSFAlgvRka+WdWjiML89OMaCII5H7IPEv2mvVroQLBVghyFZKANyKiPd3jdv7E1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ak6PjdzQ;
	arc=none smtp.remote-ip=91.218.175.213
Received: from out-213.mta0.migadu.com (out-213.mta0.migadu.com [91.218.175.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85357606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 01:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85357606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ak6PjdzQ
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QB85T4HZFKvrs55pyL+LDc2JpZno10ALnAtg0wTRkfE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798419888; v=1; x=1799024688;
 b=ak6PjdzQ3U00CbzZJVbSGNfkpaZhNGkrBAClQiXZdfsrU9fPV5bgu5K3l9S9RGHSuueG5E5o
 N8YkVebXFfWdcasZI/U10HnTELHt83bN+koo3qHSZvbBg3J7+L2zPpxHJqBdTunKIKuM9pJDkFi
 ebADNK6B9iqbW6rhj+0xDOTI=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 3e395defc176155a;
	Mon, 28 Dec 2026 01:04:48 +0000
X-Mizu-Trace-ID: 3e395defc176155a
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 09:04:33 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: qipeng ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, willemb@google.com, horms@kernel.org,
	shuah@kernel.org
Subject: Re: [PATCH net v2] selftests: net: propagate arp/ndisc test failures
Message-ID: <azG1oSQahBmPV0GE@fedora>
References: <ayx9Xleg8a1r-CaI@fedora>
 <20261224065001.652-1-goodmandqp@gmail.com>
 <ayzgm8O3v1Dr4KZn@fedora>
 <CABgadCsBr0j7agu0NhYUuxBubp2uioK9xDffN-goWhhqSPLJuQ@mail.gmail.com>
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
In-Reply-To: <CABgadCsBr0j7agu0NhYUuxBubp2uioK9xDffN-goWhhqSPLJuQ@mail.gmail.com>

Hi Qipeng,
On Thu, Dec 24, 2026 at 06:52:11PM +0900, qipeng ding wrote:
> On Thu, Dec 24, 2026 at 05:06:35PM +0800, Hangbin Liu wrote:
> > Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
> 
> Thank you for the review, Hangbin.
> 
> I also looked into the two medium-severity findings in Sashiko's
> review of v1. I reproduced both on v2 using the actual test script
> with mocked namespace setup and external commands:
> 
> - With -t 'arp help', the script can return 0 after a verifier failure.
> - A later setup abort returning 4 (SKIP) or 2 (XFAIL) can mask an
>   earlier failure.
> 
> v2 fixes the original false pass when the test cases complete
> normally. A candidate EXIT trap preserving an already-recorded
> ksft_fail produced the expected exit statuses in seven isolated
> checks. I have not run live namespace tests.
> 
> I also checked the v6.1 and v6.6 release tags. Their versions of the
> script lack the lib.sh prerequisites, so a backport would need
> adaptation.
> 
> Since v2 already has your Reviewed-by, I would prefer to address
> these remaining exit-status edge cases in a separate follow-up,
> unless you would prefer a v3.

For pre-existing issues not introduced by this patch, I agree to fix them
in a separate patch. For the two medium issues reported by Sashiko against
this patch, I think we should fix them here.

Thanks
Hangbin
