Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310338;
	b=nOyDs1bFtuS73spD9RczhjiwIEn/tF3q1xSTtvB5rdk2CBcj4e6O3wmn1yNnAF5uWlvX
	 v4cD+uJDcZs1fQLZxZzrfJ5bptVlqc6rFsZ4Q8jY0OlYorKUHwD/K2qELDB4b9Emi+PRy
	 hvV0tp9s1bJFYykXRx2wqKeWs6Cd9N/RMOw4wAXLEokqo0vF6PZOpgUaTMFcFViS0gPK6
	 i5ZfHvUwFXVvyE1Rjx1E5VsE+7KneYvGNntlN7yUkPMc3bsi1N5WLr/n6VGKBYV1uH95v
	 YFDRdZOcUGtKO72iK3NASG3aNb4TytjVsiO4HMDYK1PSs9UD5lb0+9Xz4CticH7Sl/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
	b=HD1cpc+zkAvdwA+bBW1RRrw8agag1uLekNTfU6qRYAg7MLV4Gk7TVzBmaFWy8YaQjaIG
	 LcmQR4bNzkCLie3wDeeOoL4eEnr3QijooVCtjGN0/54l+KzQck4IKmmJhSxiamFVi+c9e
	 3UVKDA16Pzj43yVk1tLVUolQOooZr4kw5UR7WQLjhqn0xeyWgpP0ra1mvo2bu43SB1fwO
	 fiqOOHX3lJly1XCiFPD70XWwp0/lTo/dOatZYJrfpU6DjC0IoLreS86fcirgPrQjXO5vy
	 3b9eGc02n1pCKonskMt11dwy4B8y6oT7/FQMuo/lo7fC0OIBeT+gl71qkEnJqDY316Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hn/M9F/B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17381606A321
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 18:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17381606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hn/M9F/B
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdbac6d6ebso271875e9.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 10:38:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798310336; cv=none;
        d=google.com; s=arc-20260327;
        b=mr/RbzjtENm9IZ1o+iupoHRuK1jQGn57IP/e6QGMcJ8TPyeiKkisJyHO+vQf8F+shl
         oAGnnRXb3rqNYeKPFz0J2JCtDgr0Au3mkSkQNnSvH0SmUqMnSwpmcY7OofqBfsu269u6
         9PFvL01qRI86Lgj1Wd7RdNNW+oNjCJpE1ydoTAivXpd9hs1xXSewqHBe2Rj3vqGdonpX
         5Ftt8rKn/aGXo56pA0bgUsYYX2Xm/zseFDhwEn5EGM7ZB6NpKUsq/FSyslfJnHc8fXmu
         NHov/BU0IueXrt184u9ktrTKZa7rQHYW+pH1/j8Vb3Usft/XRm6rroq4rb0jLsLdgtb2
         snZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
        fh=hEL6RB1A6DFywHZzCcP/vbgOv/1fTlFTf6gtnTpDa2s=;
        b=kMW3vl9VRK8za+9Sdux5NbEnczPXtFt24FiXo6y8oz+dnyZ0Uyc0qMJXP8niCfwo4x
         SGhu9dgzfr01QQcSeWYMIS7JqGmkGyx+9pn5+wVScVlhOFdD2VsXQyJRmesNU4s8WmDy
         eW0P8NtKOZ5EWjMwMlN8yFkSACVXmJqtR+91hd2dveSz6VRa2bEMNb/P4l9hiao4LnWt
         iPfi6GVQu1Zw5iDxjNjMKx8lysfwAgANT/zY793xjn4dW5L7Sr2jEZZsjGlCbxWlDB16
         +qCrCWA6AyIkIn3aAuuWlH5G7mWk9RhCyWKdWHHE+6tKM9iYWA+UWM11W/kaza5LL0lh
         OMkA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798310336; x=1798915136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
        b=hn/M9F/BM6O8qStkXvy0HK5m2eoSkdsjwEQkYP9F/wi9wH+saSweU7VRFirWwPJOsq
         s+qC5GiL8btwykgIlP6lLizWlJRmKtwHy3F717W9WqE+Q49ESsiBCgby2RjV25AefWp1
         FIcmx3CVrn9J9uAH7z9VrFYC9NzW9tmqEqSnbApKdBLEp25o4yRqnF/squI7czAHmcCb
         E69nRaNf5LmQs6VNrJBph9CjjmKU1tD00DULLe8hENNpODXOd+naShfTmM3e86YEVC6l
         x9LftvInVM2aOD+kdErZS4ANYqlN9yRZssZNx4wlT1UJV31TQRNwt6lYsks7U0kKeYob
         UODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310336; x=1798915136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EA00EUdAQupzYTQdhrfC+RF1g072LAX6n3+iuCR5Mek=;
        b=sT4dFX0+T7hAodyMuHmMFOpSiOZ8FIW65sfYNucOUifxB5BlT7sXbAZewNYaH44xxq
         pMUkLaOf+0L/XEpkL7xG7+8zq1Yne9hWsK1Oihpk81APcla4JAMYjn3bO01chnpuANr9
         8enayaQ/Y6BJE3LGb256nSimq9P8XeZYumfgLsKxGixk0giCKnzR8Iqqthk+6Bgg/o34
         E04YSuueUJuZiHJqs6inFKQj0xjvvWifDmZ49IJKppboT2Cr9ykINs5sWER/9h10i2Zp
         qY/m4z4oari9Q045S/pjeVi3PTEPRJ5kTu4DLRFi+bPr7FsiVGaMoYYOFw5u+z4BOaAL
         aROQ==
X-Forwarded-Encrypted: i=1; AL+hErFERt2vZbDGUU/vbo8LTH1uVartxt6OEJD/XKYB5QB5STM3kUffoSuIhxvj++nqzS8rWeZEEcEEP2bMwLYKOAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFpGjKaVG0IA648GhQnI2gs2U3FmyGxkuhqVsNqLOc2fLz3hZ4
	aPFsofshLWWtLRA+93baV7LSQDSOw3ScSbzPuYMNHS7s+plx4JSrnaoNTrSjVQ6EJLoA5VC37IH
	sFxRsqGCoMhZWvgapfyG+SWBeLAP8n8HGf1EUqSFd
X-Gm-Gg: AZFdTZcwmO61eFWSd/fusY+P9+cu2k8HtV1QEC5D24N/MUQUOAPXN9EYqunJ204cmXy
	obd8Qlf6AQthJUybTMoxgZ5aIOwNdcVXKzs1HHuudNfI4RPVZzCbLo5/WNNgcRU+ZZGrFYKSjai
	+XCyaB2DQkJv0kixo/vIUDnujVNAGidfAWHClo33zhWR97RVeeWY9tmM7mJ4B5kV8x04Czxzb8w
	Jq87cYZ0FQAWGb0WHSHo6Upjb2cE2+L69jEACaqoS8vK/uWCD3gO+owkj9rlzCy5+kVbclHQohh
	RGvTrOeTrwG3IgZQgpl/jDhUC9CuWykUqY9je+sdRXKkE2dDYXy2T7KfZ1w/Qlxo58f2V1SsMJf
	ddRHRkBUhZeTkz6E5q1cMbxlqAXS7qxAqVe3+2DIu9MKM48hOVmJtaQ9PqPQm0lIfHz3rL7xAEQ
	sAoxvBm3enmwmJNg==
X-Received: by 2002:a05:600c:8708:b0:4bd:c09c:eb4b with SMTP id
 5b1f17b1804b1-4bdceadb811mr2984125e9.15.1798310335968; Sat, 26 Dec 2026
 10:38:55 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226151801.371978-1-aaron.ilift@gmail.com> <20261226151801.371978-3-aaron.ilift@gmail.com>
In-Reply-To: <20261226151801.371978-3-aaron.ilift@gmail.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Sat, 26 Dec 2026 10:38:43 -0800
X-Gm-Features: Aa3M54rc8dOSY8yT0QgBqMbJMmbRD989MSYC9Pb32WVSsNxwgIAitCJMK8i1ZH4
Message-ID: <CABdmKX3WemV1ZwPCp8p9dfgTnmtGoNqNg_oGYLNK_M-9uM0LdA@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test a retry in the dmabuf iterator
To: Aaron Lloyd <aaron.ilift@gmail.com>
Cc: Yonghong Song <yonghong.song@linux.dev>, Alexei Starovoitov <ast@kernel.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Sumit Semwal <sumits@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>, 
	Qiliang Yuan <odys.yuan@gmail.com>, bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	Aaron Lloyd <aaron@iterationlab.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 7:18=E2=80=AFAM Aaron Lloyd <aaron.ilift@gmail.com>=
 wrote:
>
> From: Aaron Lloyd <aaron@iterationlab.io>
>
> Ask for one retry of the first buffer, read to the end and check that the
> next read() doesn't run the program again. Without the fix, the iterator
> starts over from the first buffer:
>
>   subtest_dmabuf_iter_check_retry:FAIL:runs after the end unexpected
>       runs after the end: actual 5 !=3D expected 3
>   #135/5   dmabuf_iter/retry:FAIL
>
> Signed-off-by: Aaron Lloyd <aaron@iterationlab.io>
> ---
>  .../selftests/bpf/prog_tests/dmabuf_iter.c    | 20 +++++++++++++++++++
>  .../testing/selftests/bpf/progs/dmabuf_iter.c |  9 +++++++++
>  2 files changed, 29 insertions(+)
>
> diff --git a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c b/tools=
/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> index 1a5dc1adae73..f6f1acb1623c 100644
> --- a/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> +++ b/tools/testing/selftests/bpf/prog_tests/dmabuf_iter.c
> @@ -265,6 +265,24 @@ static void subtest_dmabuf_iter_check_open_coded(str=
uct dmabuf_iter *skel, int m
>         } while (bpf_map_get_next_key(map_fd, key, key));
>  }
>
> +static void subtest_dmabuf_iter_check_retry(struct dmabuf_iter *skel)
> +{
> +       int iter_fd, runs;
> +       char buf;
> +
> +       iter_fd =3D bpf_iter_create(bpf_link__fd(skel->links.dmabuf_retry=
));
> +       if (!ASSERT_OK_FD(iter_fd, "iter_create"))
> +               return;
> +
> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), -1, "read with retry"=
);
> +       ASSERT_EQ(errno, EAGAIN, "errno");
> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read to the end")=
;
> +       runs =3D skel->bss->runs;

How about adding a named constant like NUM_TEST_BUFFERS and doing this
as well here: ASSERT_GE(runs, NUM_TEST_BUFFERS + 1, "runs")

If the retry hit EOF without resuming for some reason, the test would
still pass without it.

> +       ASSERT_EQ(read(iter_fd, &buf, sizeof(buf)), 0, "read after the en=
d");
> +       ASSERT_EQ(skel->bss->runs, runs, "runs after the end");
> +       close(iter_fd);
> +}
> +
>  void test_dmabuf_iter(void)
>  {
>         struct dmabuf_iter *skel =3D NULL;
> @@ -315,6 +333,8 @@ void test_dmabuf_iter(void)
>         }
>         if (test__start_subtest("open_coded"))
>                 subtest_dmabuf_iter_check_open_coded(skel, map_fd);
> +       if (test__start_subtest("retry"))
> +               subtest_dmabuf_iter_check_retry(skel);
>
>  destroy:
>         destroy_test_buffers();
> diff --git a/tools/testing/selftests/bpf/progs/dmabuf_iter.c b/tools/test=
ing/selftests/bpf/progs/dmabuf_iter.c
> index 9cbb7442646e..d4da81d52478 100644
> --- a/tools/testing/selftests/bpf/progs/dmabuf_iter.c
> +++ b/tools/testing/selftests/bpf/progs/dmabuf_iter.c
> @@ -59,6 +59,15 @@ int dmabuf_collector(struct bpf_iter__dmabuf *ctx)
>         return 0;
>  }
>
> +int runs;
> +
> +SEC("iter/dmabuf")
> +int dmabuf_retry(struct bpf_iter__dmabuf *ctx)
> +{
> +       /* Ask for one retry of the first buffer */
> +       return runs++ =3D=3D 0;
> +}
> +
>  SEC("syscall")
>  int iter_dmabuf_for_each(const void *ctx)
>  {
> --
> 2.53.0
>
