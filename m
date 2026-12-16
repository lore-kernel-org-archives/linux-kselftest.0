Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434026;
	b=S+zhUYVCyZo2f8yYdMIhpsXyX5NyWgPP84mUBbHxiVoKTj19o1fMgcah1lVkuTiES1To
	 3cc8eQ/+hgwYxfdQQ7P7pZeW7eNSSVR1YBXu92U8fQYf3EJCDtNKuxMMdC2PPZYw8J7xS
	 C554MLqj2IbIO40+gj2qGbPR9LBXrkRbWEkgpXdNMPm+KYUqKkdv5JTOoHzfFQIMaBTjS
	 TETMTbsuCtXvHzvXriyV89wiGX5tF7ukexIABHlRafFDHExZ1nZlz+l1SDjeoVmOFkTlM
	 hoQJJTowZCMMfG3oDidHuCnjwr3nohDYQfNlAa4B/Dt6kNJC/zdhVxSIK+wl01+UHLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434026;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6pY2N3h0jV4stl/ykdN9IOy7kZ5aqBQ5CmpHLfuWkLg=;
	b=ST5az5ZG78RBbv6/ZVDcTzPRAvvIVIBxTeeS0D+aRzEXYxFkN17mw3Pzg1HBJTxNDsXl
	 7XV+HgpP75840T6KsnAM3zVY050DzRlWqMsiYjgdew58wSbDFhdNBgkBXsfyEu3QLUQtj
	 u0sQ736ucpUVHigaMGQVVsSHXEK4kaBwJVGN7YQeGpa+jXW3g8O8sYVGeFpeObksSo2NG
	 ekPbKjSDmpzlJPoy3+ol8uOAJcEBZnOzHbPHicoRAb5a+oKWvsq2Y8s33OtkA0rvx4S5+
	 ht3EuD9Zp/DoRtcuUE3zL1z3Zy2kz2BMmCDlKKVZ8p2sZbpMyjkS7mQ7KJtHxVZwwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJwaERDQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29EBA606A331;
	Wed, 16 Dec 2026 15:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJwaERDQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 397B81F0156F;
	Wed, 16 Dec 2026 15:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434025;
	bh=6pY2N3h0jV4stl/ykdN9IOy7kZ5aqBQ5CmpHLfuWkLg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AJwaERDQwLqqP7SRrPjGfZFdGxd8FXM35a2PQ6T43ztSrsnkD/d4c1Y0QNVsUOzg1
	 UCx6Ww1LPcSSL5Gfn0wmXg9sG/e9ad7YD6ASEIixPtH6qZ6kYZ670CrmFJsRDH7XIU
	 xIVsgZYeL0H/oMeZPYthbg3WI0FoS/Ps+vT7vf61u5vYZK9t+uVuHOqToMaaR2NLjV
	 0MRwQy8KWIWEvjtnPqhYzvKUoYZasJyJCvboOXdRHcmoqRpy5dbbo16JvEFsxxXMb3
	 1yXT1mPOkRFlNw1iSwtegaXyCzAGjIkGYLkyKGj1wrAVA8ExMXNI2aBguKE5aAJFOk
	 DEJ8kg6yPx5Eg==
Subject:
 Re: [PATCH net-next v4] selftests: net: hsr: reject duplicate ping replies
From: netdev-bot+sashiko@kernel.org
To: mbaragiola@linux.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, shuah@kernel.org,
 matttbe@kernel.org, bigeasy@linutronix.de, hangbin.liu@linux.dev,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 liuhangbin@kylinos.cn
Date: Wed, 16 Dec 2026 15:13:44 +0000
Message-ID: <179743402477.3136.5760791768757275921@kernel.org>
In-Reply-To: <20261214141336.2299286-1-mbaragiola@linux.com>
References: <20261214141336.2299286-1-mbaragiola@linux.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch makes hsr_ping.sh, hsr_redbox.sh and prp_ping.sh
  fail whenever a single duplicate reply arrives, and no kernel fix…
- [Low] selftests: net: hsr: missing Fixes trailer for commit
  40b90bf60ce1

--

selftests: net: hsr: reject duplicate ping replies

This commit makes do_ping_long() in hsr_common.sh fail when ping reports
a positive duplicate count. It handles both the iputils and BusyBox
output formats. It also widens the cut to nine fields so that an explicit
zero duplicate count is still accepted.

> diff --git a/tools/testing/selftests/net/hsr/hsr_common.sh b/tools/testing/selftests/net/hsr/hsr_common.sh
> index 1dc882ac1c741..dcffc40b43d67 100644
> --- a/tools/testing/selftests/net/hsr/hsr_common.sh
> +++ b/tools/testing/selftests/net/hsr/hsr_common.sh
> @@ -37,6 +37,7 @@ do_ping_long()
>  	local netns="$1"
>  	local connect_addr="$2"
>  	local ping_args="-q -c 10 -i 0.1"
> +	local dup_re='[[:space:],][+]?0*[1-9][0-9]*[[:space:]]+duplicates?,'
>  
>  	if is_v6 "${connect_addr}"; then
>  		$ipv6 || return 0
> @@ -50,9 +51,10 @@ do_ping_long()
>  		return 1
>  	fi
>  
> -	VAL="$(echo $OUT | cut -d' ' -f1-8)"
> +	VAL="$(echo $OUT | cut -d' ' -f1-9)"
>  	SED_VAL="$(echo ${VAL} | sed -r -e 's/([0-9]{2}).*([0-9]{2}).*[[:space:]]([0-9]+%).*/\1 transmitted \2 received \3 loss/')"
> -	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ]
> +	if [ "${SED_VAL}" != "10 transmitted 10 received 0% loss" ] ||
> +	   [[ "${OUT}" =~ ${dup_re} ]]
>  	then

[Severity: Low]
This restores a check that do_ping_long() used to have. Before
commit 40b90bf60ce1 ("test: hsr: Extract version agnostic information
from ping command output"), VAL was compared exactly against
"10 packets transmitted, 10 received, 0% packet loss,". An iputils
summary with "+1 duplicates," in it did not match, so the test failed.

That commit replaced the exact match with the SED_VAL normalizer. The
greedy ".*" after the second ([0-9]{2}) swallows the duplicates field.
The result is "10 transmitted 10 received 0% loss" either way. This is
the parser bug that the commit message describes.

Since this fixes a regression in existing selftest code, should the
commit carry a Fixes: tag for 40b90bf60ce1? That would let the
history, and any backport tooling, connect the fix to the change that
broke it.

[Severity: Medium]
Will this make hsr_ping.sh, hsr_redbox.sh and prp_ping.sh fail on CI
debug kernels about a third of the time?

The commit message reports that a debug kernel built from the netdev CI
configuration failed 9 of 30 full hsr_ping.sh runs. Each failure got ten
replies plus one duplicate, after the node tables had fully merged.

The v4 changelog drops the node-table readiness patch. No kernel fix or
Link: to a bug report comes with this change.

The commit message says:

    The netdev CI debug jobs exposed this as a real HSR failure.

The unpatched helper passes that output. An iputils summary like
"10 packets transmitted, 10 received, +1 duplicates, 0% packet loss" is
cut to eight fields. The sed then normalizes it to
"10 transmitted 10 received 0% loss". The netem reproducer in the commit
message confirms this.

Were the CI failures only seen while running earlier versions of this
patch? If so, could the commit message say that applying it turns a
passing test into a flaky one?

The kernel also documents occasional duplicates as acceptable. This
comment is above hsr_check_duplicate() in net/hsr/hsr_framereg.c:

 * side of accepting a packet, as the specification requires the algorithm to
 * be "designed such that it never rejects a legitimate frame, while occasional
 * acceptance of a duplicate can be tolerated." (IEC 62439-3:2021, 4.1.10.3).

hsr_get_seq_block() returns NULL when xa_store() fails, and the frame is
then accepted:

		res = xa_store(&node->seq_blocks, block_idx, block, GFP_ATOMIC);
		if (xa_is_err(res)) {
			block->time = 0;
			return NULL;
		}

In the same function, hsr_seq_block_is_old() expires a block
HSR_ENTRY_FORGET_TIME (400 ms) after block->time. block->time is only set
when the block is created:

	if (block && hsr_seq_block_is_old(block)) {
		hsr_forget_seq_block(node, block);
		block = NULL;
	}

Say the first copy of a frame sets its bit just before the block expires
and the second copy arrives just after. The block is replaced and the
second copy passes as new.

The gap between the two ring copies is larger on slow debug kernels. That
might explain the duplicates seen with complete node tables.

The readiness comment in do_ping_tests() in hsr_ping.sh also assumes that
duplicates only happen before the node entries are merged:

# Wait until supervisor all supervision frames have been processed and the node
# entries have been merged. Otherwise duplicate frames will be observed which is
# valid at this stage.

Doesn't the new check then require zero duplicates at all times? That is
stronger than what the kernel promises.

Would this need either a kernel change or a tolerance for an occasional
duplicate, rather than only a stricter parser?

>  		echo "$netns -> $connect_addr ping TEST [ FAIL ]"
>  		echo "Expect to send and receive 10 packets and no duplicates."

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214141336.2299286-1-mbaragiola%40linux.com
