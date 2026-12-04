Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796416960;
	b=fNVv+YCrPvqWxYiqtP6Xx0t6BCMbdav1r8kme4ouSh2E7zhj68ibRxx5rbe1z5C4u6Oj
	 wGzY5moK1EGMrw9ClChHmKBiNjWgseIsDi/e3EF609j9j/5hY23hi9KKCodJ9YFL5arU9
	 aO2kaZRxciCxu5h1lQegrynWK2R2m1DB0W4VFzaRFbd9oMahu3HD3OEa/O5tx031m3sT6
	 2b5CfXSOn5uq7mu15jqCA0pvFbTj8qwDez9GPJysEnhrIp4Zk3/HL254pM1rIXZ/dVH6e
	 em88vjhm3rv1VVN4uxHQC4YYv+fCxaycni7h0Us5RRMDAjpWSG15jrGIa+c21jsTrsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416960;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ojkNKFs09NTdOHXbMaupKpZ8nallNM+HaENxTTYaACU=;
	b=2BhaaB038dW4pwn0aYrnNPTOmAwRkbsjfsv8w/F82B4uUEPPZtda85NO3jrEyz3zwTS/
	 6J/QxdwvAHlhsMn3x8Y2z0gurS3BZyBZCzEt7p6uCMNd6X2DcLWnpFVtuBWIf2l+TugTI
	 4Dq7vW5QeyEPBg5D8cFwrEETUcYcP9ttgF3LMSEZWcf4QFRstjPopQ7IUyPEQHQnoI8NF
	 Ky1xx4UCHHUacyLCSZ4mXrU+MJSygZbGZBs8tL4hFiEyGIxPvpyVpcJ00IjUljGcGmUO5
	 p5Sd9FM8BsSxsc9tpFdyq8lqLHElnS+D2EsE9/8iSifOZXX6ziEIbrOcx4Bps71jmPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYJnAPQF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A78606A322
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 20:42:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lYJnAPQF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 778E51F00A18
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 20:42:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796416960;
	bh=ojkNKFs09NTdOHXbMaupKpZ8nallNM+HaENxTTYaACU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lYJnAPQF2mkY8kSLO11EIFvjWAI6ld65o3sW87bezP4OZAVQ9NeOR0lmZ1livr1Vz
	 k/+VyLtwsIXYbny1Ce9/I030Avzb04AV6kiDW13ARu3ZK7oYmeG4HhRd2yWASUR+Wm
	 BifgSlHJAlcM074gQlvdR7TD+ffGi+58V6n+CD8bhYc1mCe9spC/CQ4LghqqxuE+N8
	 GNFS/m1wJBZ56nGsbuHAGecKH8KWC5h2P9592QFn3oEBusZTV7rV79iLnHAZ3VRh4L
	 QLIrZGHais++ycqlc3MCk2KF2dPKM/3wN0fQwVNWXFLkDbhlLKM59D77sOImIH9hLY
	 AgsZqs1U5ItuQ==
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afeb9b16e8so12218261fa.0
        for <linux-kselftest@vger.kernel.org>; Fri, 04 Dec 2026 12:42:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGfkmmAdlZz0yuEMA1UbaMjVGDQvnPN6SwliHU3PJszpJOGv6+cP232MqEQYqDxSMmgsickJmPfeZhRuP1dJQg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qASh/W5V5r7o6zI3kFtwxAZiN9zjfixm+KcMpF79twG/VRWNG
	ukfQKeTSlRttHTNMCrTokPRSJ26t4c+SuYS9aH+LqNXuJfpUjHXMWzoQyIrKCdF3KZdsO0sJq5g
	k4WwRNR+cHGb+qZeXnnjlFVJFYsYo9r8=
X-Received: by 2002:a05:6512:2216:b0:5bf:b996:d8ee with SMTP id
 2adb3069b0e04-5c3861b8982mr765810e87.47.1796416958892; Fri, 04 Dec 2026
 12:42:38 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-kselftests-cpufreq-exit-status-v2-1-d7ce1f091383@oss.qualcomm.com>
In-Reply-To: <20261204-kselftests-cpufreq-exit-status-v2-1-d7ce1f091383@oss.qualcomm.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 21:42:25 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0j8ikt8r68OrF3sWde1GcNa7Of1R1rs7j7BhCZ5cFf5zA@mail.gmail.com>
X-Gm-Features: Aa3M54qcpWlkFOLEOuGy6vMQMoseB_fbz3MlO2GQJTTO2Ohk0H_y2zNE6ceNOjU
Message-ID: <CAJZ5v0j8ikt8r68OrF3sWde1GcNa7Of1R1rs7j7BhCZ5cFf5zA@mail.gmail.com>
Subject: Re: [PATCH v2] selftests: cpufreq: Propagate do_test() exit status
To: =?UTF-8?B?TG/Dr2MgTWluaWVy?= <loic.minier@oss.qualcomm.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Shuah Khan <shuah@kernel.org>, Muhammad Usama Anjum <usama.anjum@arm.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-pm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
	=?UTF-8?B?TsOtY29sYXMgRi4gUi4gQS4gUHJhZG8=?= <nfraprado@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:45=E2=80=AFPM Lo=C3=AFc Minier <loic.minier@oss.qu=
alcomm.com> wrote:
>
> main.sh runs do_test through tee and checks ${PIPESTATUS[0]}, but by the
> time the "exit ${PIPESTATUS[0]}" in the if body is executed, PIPESTATUS
> has already been overwritten by the [ test, so the script exits 0.
>
> The exit status of do_test() has been lost since commit 40d70d4d6097
> ("selftests: cpufreq: Write test output to stdout as well") moved it
> into a pipeline, so that its exit no longer terminates the script.
> Commit c7e84706fd3b ("selftests: cpufreq: conform test to TAP") added
> the PIPESTATUS check to propagate it, but the check never worked.
>
> As a result, when do_test() bails out, e.g. with "No cpu is managed by
> cpufreq core, exiting", the test is reported as passing:
>
>   # Bail out!  No cpu is managed by cpufreq core, exiting
>   # # Totals: pass:0 fail:0 xfail:0 xpass:0 skip:0 error:0
>   ok 1 selftests: cpufreq: main.sh
>
> This was hit on a Qualcomm Glymur laptop with CONFIG_CPU_FREQ=3Dy but
> without CONFIG_ARM_SCMI_CPUFREQ, so no CPU had a cpufreq policy.
>
> Save the pipeline status before testing it, so that the failure is
> reported:
>
>   not ok 1 selftests: cpufreq: main.sh # exit=3D1
>
> Fixes: 40d70d4d6097 ("selftests: cpufreq: Write test output to stdout as =
well")
> Signed-off-by: Lo=C3=AFc Minier <loic.minier@oss.qualcomm.com>
> ---
> Tested on a Qualcomm Glymur laptop without CONFIG_ARM_SCMI_CPUFREQ:
> the bail-out was reported as "ok 1" before this change and as "not
> ok 1 ... # exit=3D1" after it.
> ---
> Changes in v2:
> - Point Fixes: at 40d70d4d6097, which introduced the issue, and explain
>   that c7e84706fd3b's PIPESTATUS check never worked (Zhongqiu Han)
> - Link to v1: https://patch.msgid.link/20261202-kselftests-cpufreq-exit-s=
tatus-v1-1-05e9c2a9a075@oss.qualcomm.com
> ---
>  tools/testing/selftests/cpufreq/main.sh | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/tools/testing/selftests/cpufreq/main.sh b/tools/testing/self=
tests/cpufreq/main.sh
> index f12ff7416e41..03163cd7813e 100755
> --- a/tools/testing/selftests/cpufreq/main.sh
> +++ b/tools/testing/selftests/cpufreq/main.sh
> @@ -207,8 +207,9 @@ prerequisite
>  # Run requested functions
>  clear_dumps $OUTFILE
>  do_test | tee -a $OUTFILE.txt
> -if [ "${PIPESTATUS[0]}" -ne 0 ]; then
> -    exit ${PIPESTATUS[0]};
> +ret=3D${PIPESTATUS[0]}
> +if [ "$ret" -ne 0 ]; then
> +    exit "$ret"
>  fi
>  dmesg_dumps $OUTFILE
>
>
> ---

Applied as 7.5 material, thanks!
