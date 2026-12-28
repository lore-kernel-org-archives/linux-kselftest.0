Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798446434;
	b=N2FpVhqfHrZ9S2zOzCR/ziDHDHNEgE856tbWlbAW76A2J8ivliKRc31iGJQV5twv1Y5A
	 0vU1ONlowi8eo0caQSF9s5XOx63ROrFjZK/kyTx8j8TUEX5FCzKtiSavf9XMBq2RpkcsC
	 HyqfKjYAHJogXCAc0wLO39FL2pU+TGic8L0oD/ztI1GHqUiB3QsyJgPBTT6s/KU4ODHTy
	 1VWyiCg/7hHnmExtwYL5GMn65Ioj0CRqX/OQxW0F3rkhkiaWTTfwVJfDBNuWi0iFtvJWD
	 Ssx36U1mjNdAXTDraNh63ohECv807SUVLcLmdmP4UZSDpPJy47+f4gA7THwYpmTqSXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798446434;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iU432rUwoVJBz3Gan/IY3nK2efePZunfQet4uEi8I3o=;
	b=oZ/IQTZrqWUICHWObGoulTlCoN6Gn9jX/iNYrh+RH3Rq1JDnuQ/KeTf9EiskxePF5ZkP
	 ENzPJnYsAYX6g48n3op7/ChI8dn29KcNLs4nyQBA5zgVU7m7Cg5HNOQMmfbT6e546HF2K
	 BMrF2A5xAvf/AlPQqesvmolfbD6jy0CV1QcbVaIOIuqBOWr85plLD8cFmad5/MKWWLGS6
	 4XGv1IKSwKYElIEab6yw9hO1gChrhHPkhqhHM+HhFECcvaJ2YfJk2PR/1bRpmgdJgDZv2
	 VUSkm+k+cx+LgFJMNA6LNFnkRXx1uhM/5pMzKxvzBSuk2iOmZSGWx0kHYOLYzknzvQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OM13aLH2;
	arc=none smtp.remote-ip=91.218.175.29
Received: from out-29.mta0.migadu.com (out-29.mta0.migadu.com [91.218.175.29])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE66606A68C
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 08:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADE66606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OM13aLH2
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M2RKvLiL46W3ZsuVZo+jyD0PAdQVVPua7Wfz0qmshVU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798446431; v=1; x=1799051231;
 b=OM13aLH2yFzqaEa++ZnyehiZBXEvbvWcuaOPZVZ2TF09eYClKnnsVhEjYfbvuCuf5YCBROo5
 6qjZQFW6yUYuf8fPemxoJrKlMNVx5jwV2Ql73o/Y3ONE4qU7RBqoZf4qNiCIVvhe9IxnErrYzwf
 W3lzGPgj/zRacTE+84XCUKmg=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 5a8a5d67c7a82fad;
	Mon, 28 Dec 2026 08:27:11 +0000
X-Mizu-Trace-ID: 5a8a5d67c7a82fad
X-Migadu-Flow: FLOW_OUT
Date: Mon, 28 Dec 2026 16:26:52 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: qipeng ding <goodmandqp@gmail.com>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
	dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	willemb@google.com, horms@kernel.org, shuah@kernel.org,
	fmancera@suse.de, kuniyu@google.com
Subject: Re: [PATCH net-next] selftests: net: fib_tests: preserve failures
 within route count groups
Message-ID: <azIdTM-2aZLPJJRw@fedora>
References: <20261225073156.968-1-goodmandqp@gmail.com>
 <azG8OiL4ZLm4ZtL3@fedora>
 <CABgadCtE=e8zyBrmR+kPamX=6h4eguf+dVCmm+qPBKrTJhTobA@mail.gmail.com>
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
In-Reply-To: <CABgadCtE=e8zyBrmR+kPamX=6h4eguf+dVCmm+qPBKrTJhTobA@mail.gmail.com>

Hi Qipeng,

Please do not reply as a new standalone email. The reviewer's reply may
contains context information.

On Mon, Dec 28, 2026 at 03:23:47PM +0800, qipeng ding wrote:
> Hi Hangbin and Ido,
> 
> You're right that a single check_rt_num() followed immediately by
> log_test() works as intended. My concern is with the groups that
> make several check_rt_num() calls before one log_test().
> 
> If the first count comparison fails, RET becomes 1. If the next
> comparison succeeds, the current helper resets RET to 0 before
> log_test() sees it. The group is then recorded as passing even
> though one comparison printed a failure. The global ret can
> remain 0 if the other groups pass.

In that case, you can add a log_test after each check_rt_num. e.g.

        check_rt_num 5 $($IP -6 route list | grep expires | grep 2001:10:: | wc -l)

        # Promote to permanent routes by "prepend" (w/o NLM_F_EXCL and NLM_F_REPLACE)
        for i in $(seq 1 5); do
            # -EEXIST, but the temporary route becomes the permanent route.
            $IP -6 route append 2001:10::$i \
                via fe80:dead::2 dev veth1 2>/dev/null || true
        done

        check_rt_num 5 $($IP -6 route list | grep -v expires | grep 2001:10:: | wc -l)
        check_rt_num 5 $($IP -6 route list cache | grep 2001:10:: | wc -l)

        # Trigger GC instead of waiting $GC_WAIT_TIME.
        # rt6_nh_dump_exceptions() just skips expired exceptions.
        $NS_EXEC sysctl -wq net.ipv6.route.flush=1
        check_rt_num 0 $($IP -6 route list cache | grep 2001:10:: | wc -l)
        log_test "$RET" 0 "ipv6 route garbage collection (promote to permanent routes)"


But your patch only reset RET before each check_rt_num, which doesn't resolve
the problem.

Thanks
Hangbin
> 
> The proposed change initializes RET once per independently logged
> group and leaves it set on any failing comparison. I have verified
> this behavior with synthetic count fixtures.
> 
> Ido, thanks for the guidance on testing and timing. I'll drop the
> Fixes tags and run the full fib_tests.sh on both regular and debug
> kernels before submitting v2, once net-next reopens and the
> requested validation is complete.
> 
> Best regards,
> Qipeng Ding
