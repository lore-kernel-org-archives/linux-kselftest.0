Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798442640;
	b=4NWrA2Np5fKzaKQ70PqMbcccORcyJEQgzEWvxo++8LXqdBJAKrM5u47rWwsbTkd3GE7l
	 bSzQ8F7BFH/Y9IzA+zDMJEvAaWl4txvUGjDTeSwcg2FDlHW1jraTD/WmY2tyfe3t90gC+
	 ohj7JZHXpCKXGAQK4nJ+WaOzPC7Mw8Oy2xKYXXG5osCzA0OgrS8+p2yPvDWuTrteQojwe
	 yF9sv0XCWUA5fOHQfweO8bO6txZ1jF8ZkMn6Ldp5e9SOOQ8l41U4uUTyUDy7OjQyneMYa
	 /xK6Owd3OCbKQ1NJcyyMF+bQtHzKOqikLWL2xNfNTXwMA7sLm447EFIG5hzzk3G94wA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442640;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AmRJsBB3ScMQfUFgFnmLtmp3JKzwgwYFZxazdpQVKnU=;
	b=lGBT06CaWqy0p/zHaDgSmIsIuHwotQujHBmmYq+VIIj4tlYnuA9Y6kCpCrkrHyTvmie4
	 kgx4z1TC6gqJdeB4Na2+vB5mq9hXfaE5T9fYlMpKuCxibN2EgrdugtKosF9JeDh7qF8ft
	 Jvi2vVeB4eIYxVdRwq5WUj0WHol9e14mJHp1Aw3fl+XL3DnPpnmofQbCc77uLdwT2Db7k
	 zbkLdeJrFiMVI0od9iaBqb1LF+bhBzExTmnYfNXBUNBiSPeIrZq0X99Zuw1bqoR3p59+0
	 VNLZJm2EvtFnlKI9RNAA24+bXDAWoYyTWUrjPJPLdakLXlDFgrLIi+nKXX13sslBUFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqX+KOxY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00579606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 07:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00579606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqX+KOxY
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7d5547177so40527337b3.0
        for <linux-kselftest@vger.kernel.org>; Sun, 27 Dec 2026 23:23:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798442639; cv=none;
        d=google.com; s=arc-20260327;
        b=ll2CCBCVpONB1PYul9pz/1v9itY0rYXPjtF1MhYISZ1TKc7/ZsIEFC1oSJTq228/y0
         IuRwK+HEIcD4AJ5PIFSzunfVjQNJUlEwD/oLbR9Kq/XfjqzP50G3WaQxgo6TeIyiumZD
         e6IlJxCLZ4lJQO5ZacB2OpYalME1QNXl6Pq+YSTIg02b3cLD7vgiFpzXa1blm9pPuy4B
         WfnmFjl4tV5eHjhhbCzuBg6wmLmikrxNhPkacP4RoxiZjqhDxvEPurfaYjq6pLDU+lkg
         Zi6rdTV8zw/eyWTM6DKQuyNFa3smjct5I1N8vTSyHixDMiUQauGZJ63/rbzL7ZvPS8BJ
         3Kag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AmRJsBB3ScMQfUFgFnmLtmp3JKzwgwYFZxazdpQVKnU=;
        fh=XCCQUC93q3xtnKc3YNTGhdFc/Ot/+RydvDYLw/3s4Qs=;
        b=h6lXACYzLZYVnLwJB9tAQpvL+nozb2s03xRDFU/+1TzUnwkJOwDXemttdYWb/1qI8L
         QriK4GbdcgTZG8EPSJRFjAWstr70q6WGBbpMUTjxXahMEvdPnwlzDLZZeD9E4+XnCtoh
         85UWMjybdlmG88qhq/+iqQOVzoO9aMW1ZzYTDF1RwT9pZrg0KiAulegj3bZ/9gqGn4de
         PbJcsUvKhJv7yZAK0nHcPIipppIB4UmBfpCtTyecJgtA3ZHLigkruEXdPMTijOdB6GTL
         LcEXFNQn5eXsZUBrcEHT9GNR945XtnqLPOS+GzKzv9Mbj4fRMy8oFky3ASLrysOeiGYk
         eiug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442639; x=1799047439; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmRJsBB3ScMQfUFgFnmLtmp3JKzwgwYFZxazdpQVKnU=;
        b=zqX+KOxYc7FBG9yZQmT6mikkPPXKzwcZ9BWWGR+mgUSII04Gq93L0n76rTTZGfDyLY
         Lnatvo8s0zf+gUAgCYvTzo/5isURXlLJ2BDDW+OJZSgi6bA50xFsHkaxbm34aVQxDm6R
         RTO7dtzFWcIOvfW+fCs8fdYn+sfwamiKf3YrgjWL6ZKwjarnZLNx534Nwcqg6bQguxrI
         7F7kdhu7DPdr5/kUig4F+PsYvKsdMI3MTHOkuKr1eyVk3D6CFWFxLGsxotOvkar6SAKU
         UiQ+QCXZ5t3ntGbpDzjAysC6mYa+BhvJEpUiCKK1UzyRqcKmPQPMUwch2Ts7eZeNxGGJ
         s5Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442639; x=1799047439;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AmRJsBB3ScMQfUFgFnmLtmp3JKzwgwYFZxazdpQVKnU=;
        b=amdTwBp8WaggcnzZn8jeOMQb3TFsioeaMWCqgHUuvejuflcyzWTpUeV/2FsUH9SErI
         nOOssO9HrSnKX1h5mJ7GoxqqNsFe16I8CrywKf4OW6kx3FZh7xsoSC36biu/j4U47MAA
         nLue2RtCRm1xnvVbHOTgtjGfhMyFAEMzwCxwoQiYo9icmUTwDKlB0KWHsxDdb386v/cD
         AmVgW5cABmp14c/AF0W/+kxTGKyVSb5aUitoi+loDNxTlZK8USbbWNyIXuJ/UnUid//S
         w4aQP49NlClIro+o7wP+xyl2nb/Fg4VIfJj0lWfmhPeo1l4+IGblByzQUXae6bmqpCAW
         GoyQ==
X-Forwarded-Encrypted: i=1; AL+hErEhsgVGWkT7tBKfYLBDGPKclYNvzbhJmu87iLzCjikG0LaAkRj8OOdUDaCJRqiV6WXBO3smLoiktzdBpqjYo7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3a+UMkpdmB1L4RM1yVo4bZcfDwL00H9faPXZR66AvwaFTwKQC
	ogprHxQPTSN6nfh37SUv3ChkE8Bkl+3srP5fEt/OXTYAzlWyfbRbcyCai7xSKlAuy4Wprk7+BaA
	dEB0AENt6TshVzbysHfqH/h+v3jaataM=
X-Gm-Gg: AZFdTZcrsgN2duxKVBTtTK0GXWWqZrs06KGkh46a33bJW8egwDI1RPtul4m0cIfOHPt
	1dl6opVyPOPkxZB78cItVHsDlE5KbMWBBfoBlcNNSVzAIjLftLA0tmNUM/hLob8rDBcvX90p744
	+Z5pplKeHmjzKIyohd3tMjlebPwrpitCAu57JIWNlzXHD8Beaalvye5w2fFT9WVxKCuGr9vt77u
	zBxeWpTvJjyXL/dmqXCOwo4HMNFk2ahs8d7meuyGolZAcm88Zbc3nSQhFMsT6wyy/NiW61+dqkM
	214tpU8Q1ZHm2iOmlAEnm6KlQPPxBwL2LudfU3OHnkNj4bYOd6PFU6BzaT1FzbXcXCOsjlf/bZ0
	OITEFkAJPjZygd99HoCyfFEn/oz+b8/vGxJG2UADDDm6Bd597JzaPanfrAZo2hg6Pz9C5eqc1oX
	KNYCr5tMvN9ycYkwjbh7pyBXuMQgv4h/27sRZKdVAU1xBQRBqUoKlv7lEXLLPg7nleghj8HO2Sm
	+bwMT1hKaEc+FaxbGjQ0OX8WeEEiloRy/0Q
X-Received: by 2002:a05:690c:34c9:b0:8b9:3adb:77f4 with SMTP id
 00721157ae682-8b93adb8a14mr29395877b3.37.1798442638807; Sun, 27 Dec 2026
 23:23:58 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225073156.968-1-goodmandqp@gmail.com> <azG8OiL4ZLm4ZtL3@fedora>
In-Reply-To: <azG8OiL4ZLm4ZtL3@fedora>
From: qipeng ding <goodmandqp@gmail.com>
Date: Mon, 28 Dec 2026 15:23:47 +0800
X-Gm-Features: Aa3M54oVjlfC2xv_k-pecCLfHeY7CQH9uiYhy7XXfy53NfOfBbN2jeRs9G1uTcQ
Message-ID: <CABgadCtE=e8zyBrmR+kPamX=6h4eguf+dVCmm+qPBKrTJhTobA@mail.gmail.com>
Subject: Re: [PATCH net-next] selftests: net: fib_tests: preserve failures
 within route count groups
To: hangbin.liu@linux.dev
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, shuah@kernel.org, fmancera@suse.de, kuniyu@google.com
Content-Type: text/plain; charset="UTF-8"

Hi Hangbin and Ido,

You're right that a single check_rt_num() followed immediately by
log_test() works as intended. My concern is with the groups that
make several check_rt_num() calls before one log_test().

If the first count comparison fails, RET becomes 1. If the next
comparison succeeds, the current helper resets RET to 0 before
log_test() sees it. The group is then recorded as passing even
though one comparison printed a failure. The global ret can
remain 0 if the other groups pass.

The proposed change initializes RET once per independently logged
group and leaves it set on any failing comparison. I have verified
this behavior with synthetic count fixtures.

Ido, thanks for the guidance on testing and timing. I'll drop the
Fixes tags and run the full fib_tests.sh on both regular and debug
kernels before submitting v2, once net-next reopens and the
requested validation is complete.

Best regards,
Qipeng Ding
