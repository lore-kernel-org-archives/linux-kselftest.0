Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174309;
	b=hx+C/g8R6j2A1Lv0flUoffd5wmMI+PEwe4Gwlpg5rGbGieHbQtSYSPmfUIcCW89C86vZ
	 8jXzw3KGFJbkZev+BB7AjRvd9w45+zew5O4QrLzMq6ZlN+cuFRjh8iEuleGDaI1YzxVsh
	 1G/AhFRBInni5jUVT7nmKA+JaOPKlN5STanrTFcNufs2lgXHGwfZ6K709qHRSKoND5SW5
	 gi+tuge5x+43Q0bVi67Yh8OGb8zHnY71KbCwSXyi6cdLiZBlrI9EsKUVMGnzmRF02KNGI
	 Y2NpWNKHNI/MjZ2rIJOyelqUSw3eOq5Z1VKHU774bBoFTg/IrO/5q4j3bj8Cy/bu3cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
	b=IkoBNKFr7WT9TpSR+qJOCwXak8il25HduiKc5Y+cFxusKsBG0nGHFkmaAR4ShAnZruIT
	 LTR25hMcJDBZBDL2Vz5+005U3LTgWdeCmx+8ELEak7B5sJgSdfWLtrn+N0KpJupDpDJag
	 BIaBROqS0yMoba4dnwwzINQobEyRn6dCuBY9UYVzud2f/O9VNl+gA/j8ackpbi87somwR
	 ThrXzle1Hffg5x1jeckxPWx1dBjpIzq5V7TazaTytOR/VKmUjglooZMMW+AMCRtuIO5Hg
	 rH4Z4DVvZDpIdLriVBZqXLHO5j+oxz0lTZVNZihx8iQtdMzAfnaCfSE79RydlQ5Rxkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLwGaz46;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520D6606A327
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 15:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 520D6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLwGaz46
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8633b750a12so1399709a34.2
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 07:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174308; x=1797779108; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
        b=wLwGaz46OOM6iL1Quf8+oN+BMekXcRUZsNhnEZ3H0GLTUKskW0ssSh2zG9+f3bgyOq
         UtHJJOIcz9b3lkZ7Brx4U0UgQGr2PpXhxuuvz7mGQlrQfS8bOEysCSoxnq2ii1Mnqavy
         q5SSilEU6JxotvjxEr9/vmO51BaeoxF4mPi6deDOY5OFs/pH/GoMHL0tTiJn03VPPXDM
         82EuEFb/vtKuq96n8A3W55qu6DkDDIm2jsbo1VLeqYLB6JvN+7Mg3bMp32p4eIXtCxHp
         uiI7vtrHjfqSMXsprmhYNcTg8eqLrnwuhWSGdNZ0wP//NKLHQOS0zEDqxDg3X04Ps2Hs
         6qiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174308; x=1797779108;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
        b=vdZNhwxEaU0YcwSbKCmX5eDLB6Z/knNoW8/nw1mIKEOJu6nNI3/vHAjPnGG3M/dZBn
         GRO6lbd7KesRFKNdsXBZKGqQE7UvUIncPwxUe+oMeITUlHQdotMB4U1MtEeoody4f9L9
         mWjmpXguscoTie4lvGopiDM6uihaxdmvdyTndR8VW005e2XLXGI3dbbUh0t2ikRzNG5d
         wTOwaWD3vs8EeDlPYdg3x4OjZTaSJQudl3hDk6oJeM+uv3gNxzRiK+ciPz/MQjQDhA3s
         bZWJpz12f7dGI5+5TZJoCVn4DpZEZH3tboR+QdLg8m0Xqp4DPwX+hoaiZ37yD5AKc/uK
         Gp9A==
X-Forwarded-Encrypted: i=1; AL+hErEcRkAh1wUL6X8TnSq7i6Zya/UpMKY2ge19snIYSvGi+fhFdIKgz98SdRwq7oU9o6ELO7aitqEZGSsgXjUVBnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1IhqIUvID94DCAPdV1HisGFLKw5HyCK3pcMYkJnfCLQcxYjuM
	dwSVIMxIeWr8MqPj+35/MQK3wx97S0MLb4LbZi8NP2EGF/jNG4Vg1KU0
X-Gm-Gg: AZFdTZfypJT4kn5vTdpn6Tw+5b8Qig2bJbP/dBwbNk6/TgnO+Du7n7ESHjnsqUqxwBr
	QTvAsm9qB72i91R6T2+JNFyLy+8TqphDEEV00M8eVUtm/jyX27k26TFTCRWN+d6Z57Y7k9BAhw5
	/rbtGczpsNTYpGHgABa6yqnfSbafe+zibl8laFd3kerzOfqQi+qxTfl4s/28qumi/lxu8b1bJ9k
	xRiemY4FnO8NjWAf4HXRFZr0iyl5x6l8wZbYaTDPRidKW6ktnyDYVz1WL6SOhQU1EFuL1isHsN9
	WZpHF1/99hhtoT5ld6U6cAVwThgI+tzCD7H6bpJoUoKXLtMdE/6PYMml/M/kQDNm64JDr8s8JhF
	VDcacvaLlKjQciVGljrIzEUxw7whrXqgDQDNpofGrDj6cEoWHdT+SdM+nzUQBMe2I10ROhxpiVO
	lT2lm0ZKasuyeCcziXFH94q2HQ+E70JlpAPiSlBLTyBFu1B+MocJjsYScy+daJKh3B3t6MwNC7R
	+wJo8ZLsEz42IFx8erE73IBRlawOzVc8kwgigzsYJFGY8EgjDwgT9lBWzApX/1TJqslsZ8ljrx8
	jVF7E7NEz3HjWYc67cOi/o12KrnELQgqEbOSN/V2FOQsTw7aO0Ja7aI97tZuI+jpQZrlTDlHiAJ
	JxsdcW2YMuEQKJv//v/rlOmSb9PL9UdenMudxedJYlLpvMpP535zs7U8=
X-Received: by 2002:a05:6808:c234:b0:57f:a59:3db5 with SMTP id 5614622812f47-57fe9a6e78amr5818269b6e.14.1797174308200;
        Sun, 13 Dec 2026 07:05:08 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm4013333b6e.1.2026.12.13.07.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:05:07 -0800 (PST)
Date: Sun, 13 Dec 2026 16:04:40 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] selftests: ublk: test shmem zero copy with
 NEED_GET_DATA
Message-ID: <ax60CIIRVeiMUukT@fedora-laptop>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
 <20261213140605.955215aed5d442f4@gmail.com>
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
In-Reply-To: <20261213140605.955215aed5d442f4@gmail.com>

On Sun, Dec 13, 2026 at 09:06:05AM -0500, Peter Graham wrote:
> +if ! _have_program fio; then
> +	echo "SKIP: fio not available"
> +	_cleanup_test
> +	_show_result "$TID" "$UBLK_SKIP_CODE"
> +fi

The EXIT trap cleans up everything, so the skip branches can just
'exit "$UBLK_SKIP_CODE"' after the echo, as test_shmemzc_01.sh does.

> +	flags=$("${UBLK_PROG}" list -n "${dev_id}" | awk '/flags 0x/ {
> +		for (i = 1; i <= NF; i++)
> +			if ($i == "flags") { print $(i + 1); exit }
> +	}')

Please make it a helper in test_common.sh, next to
_get_ublk_dev_state():

	_get_ublk_dev_flags() {
		${UBLK_PROG} list -n "$1" | grep "flags" | awk '{print $9}'
	}

Otherwise looks fine. The test fails without patch 1 and passes with it
here.

Thanks,
Ming
